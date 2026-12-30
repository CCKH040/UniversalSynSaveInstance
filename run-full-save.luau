-- UniversalSynSaveInstance large-map profile; client-side exports cannot guarantee unloaded regions.
-- Tries the user's original upstream first, then an alternate public fork, then local cache.
local sources = {
  'https://<scrubbed-url-domain>/luau/UniversalSynSaveInstance/main/saveinstance.luau',
  'https://<scrubbed-url-domain>/phoriah/UniversalSynSaveInstance/raw/branch/main/saveinstance.luau',
  'https://<scrubbed-url-domain>/Peerless17/UniversalSynSaveInstance/master/saveinstance.luau',
}
local cache = 'ussi_cache/saveinstance.luau'
local failures = {}
local function compile(source, label)
  if type(source) ~= 'string' or #source < 100 then return nil, 'empty or truncated response' end
  local ok, fn = pcall(loadstring, source, 'saveinstance')
  if not ok or type(fn) ~= 'function' then return nil, tostring(fn) end
  warn('[USSI] Loaded source: ' .. label)
  return fn
end
local chunk
for _, url in ipairs(sources) do
  local ok, src = pcall(game.HttpGet, game, url, true)
  if ok then
    local fn, reason = compile(src, url)
    if fn then
      chunk = fn
      if type(makefolder) == 'function' and type(writefile) == 'function' then
        pcall(makefolder, 'ussi_cache')
        pcall(writefile, cache, src)
      end
      break
    end
    table.insert(failures, url .. ': ' .. tostring(reason))
  else
    table.insert(failures, url .. ': ' .. tostring(src))
  end
end
if not chunk and type(readfile) == 'function' then
  local ok, src = pcall(readfile, cache)
  if ok then
    local fn, reason = compile(src, cache)
    chunk = fn
    if not fn then table.insert(failures, 'cache: ' .. tostring(reason)) end
  else
    table.insert(failures, 'cache: ' .. tostring(src))
  end
end
assert(chunk, 'Could not load UniversalSynSaveInstance:\n' .. table.concat(failures, '\n'))
local okInit, exporter = pcall(chunk)
assert(okInit and type(exporter) == 'function', 'Serializer initialization failed: ' .. tostring(exporter))
local options = {
  mode = 'full',
  Binary = true,
  CompressionMode = 'lz4',
  AlternativeWritefile = true,
  Decompile = false,
  ReadMe = true,
  ShowStatus = true,
  IgnoreSpecialProperties = false,
}
warn('[USSI] Saving accessible client data. Streamed-out regions and server-only objects cannot be guaranteed.')
local okSave, err = pcall(exporter, options)
assert(okSave, 'USSI export failed: ' .. tostring(err))
warn('[USSI] Export finished; verify file integrity, terrain and coverage in Roblox Studio.')

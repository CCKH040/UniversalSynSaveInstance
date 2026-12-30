-- UniversalSynSaveInstance large-map profile for authorized place backups.
-- Uses the existing upstream engine; does not claim to repair its internals.
-- Credit: UniversalSynSaveInstance https://<scrubbed-url-domain>/wx4ThpAsmw
local Params = {
 RepoURL = 'https://<scrubbed-url-domain>/luau/UniversalSynSaveInstance/main/',
 BackupURL = 'https://<scrubbed-url-domain>/phoriah/UniversalSynSaveInstance/raw/branch/main/',
 File = 'saveinstance.luau',
 Cache = 'ussi_cache/saveinstance.luau',
}
local function fetch(base)
 local ok,source=pcall(game.HttpGet,game,base..Params.File,true)
 if not ok or type(source)~='string' or source=='' then return nil end
 local compileOk,chunk=pcall(loadstring,source,'saveinstance')
 if not compileOk or type(chunk)~='function' then return nil end
 if type(makefolder)=='function' and type(writefile)=='function' then
  pcall(makefolder,'ussi_cache')
  pcall(writefile,Params.Cache,source)
 end
 return chunk
end
local chunk=fetch(Params.RepoURL) or fetch(Params.BackupURL)
if not chunk and type(readfile)=='function' then
 local ok,source=pcall(readfile,Params.Cache)
 if ok and type(source)=='string' then
  local compiled,fn=pcall(loadstring,source,'saveinstance')
  if compiled and type(fn)=='function' then chunk=fn end
 end
end
assert(chunk,'Could not load UniversalSynSaveInstance (network and cache unavailable)')
local exporter=chunk()
assert(type(exporter)=='function','UniversalSynSaveInstance did not return a save function')
local opts={
 mode='full',
 Binary=true,
 CompressionMode='lz4',
 AlternativeWritefile=true,
 Decompile=false,
 ReadMe=true,
 ShowStatus=true,
 IgnoreSpecialProperties=false,
}
warn('[USSI] Full mode includes accessible game hierarchy; unloaded terrain and server-only content cannot be guaranteed.')
warn('[USSI] Large-map profile: binary requested, appendfile chunks requested, script decompilation disabled.')
local ok,err=pcall(function() exporter(opts) end)
if not ok then error('USSI export failed: '..tostring(err)) end
warn('[USSI] Exporter returned. Open output in Studio to verify terrain, map regions and file format.')

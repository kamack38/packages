$ErrorActionPreference = 'Stop';

$packageName = $env:chocolateyPackageName
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url            = 'https://github.com/schollz/croc/releases/download/v11.7.3/croc_v11.7.3_Windows-32bit.zip'
  url64bit       = 'https://github.com/schollz/croc/releases/download/v11.7.3/croc_v11.7.3_Windows-64bit.zip'
  checksum       = '688e580884a5114c2f8d6943d8053302da3abdf50f066a1b972b437dd7815828'
  checksum64     = '277162f9f7c1007963c4bd979e37a5951d3e826c739a061082e9fb9afb452f13'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsDir
}

Install-ChocolateyZipPackage @packageArgs

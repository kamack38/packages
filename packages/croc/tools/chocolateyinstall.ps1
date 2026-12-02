$ErrorActionPreference = 'Stop';

$packageName = $env:chocolateyPackageName
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url            = 'https://github.com/schollz/croc/releases/download/v11.6.8/croc_v11.6.8_Windows-32bit.zip'
  url64bit       = 'https://github.com/schollz/croc/releases/download/v11.6.8/croc_v11.6.8_Windows-64bit.zip'
  checksum       = 'f3e594476ad683537f7764098badb4c2f758207763fb56f4f9687798c22ee609'
  checksum64     = '7611dcb49ee356181ff5bcbb5d41d15467f705b71abb556f365830cfed1f5f42'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsDir
}

Install-ChocolateyZipPackage @packageArgs

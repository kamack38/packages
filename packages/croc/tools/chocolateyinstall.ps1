$ErrorActionPreference = 'Stop';

$packageName = $env:chocolateyPackageName
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url            = 'https://github.com/schollz/croc/releases/download/v11.7.4/croc_v11.7.4_Windows-32bit.zip'
  url64bit       = 'https://github.com/schollz/croc/releases/download/v11.7.4/croc_v11.7.4_Windows-64bit.zip'
  checksum       = '89d60f9cdfc4d16a8c6988fa7792266c2caa297876ee275bed198df8516f7666'
  checksum64     = '5c1befeafe1d4e6fa6d232a1f2ac330e6664b16b81c9cd8cf979bae215372f96'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsDir
}

Install-ChocolateyZipPackage @packageArgs

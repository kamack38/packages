$ErrorActionPreference = 'Stop';

$packageName = $env:chocolateyPackageName
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url            = 'https://github.com/schollz/croc/releases/download/v11.6.9/croc_v11.6.9_Windows-32bit.zip'
  url64bit       = 'https://github.com/schollz/croc/releases/download/v11.6.9/croc_v11.6.9_Windows-64bit.zip'
  checksum       = '77c0eb518e54b3bdbe44ee74f981152ccb02dc2481976fbe26b13f943e6a4a95'
  checksum64     = 'cfa73df2037df4649190737febd60613321e1dc3186d01ce403f61f00afe11e3'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsDir
}

Install-ChocolateyZipPackage @packageArgs

$ErrorActionPreference = 'Stop';

$packageName = $env:chocolateyPackageName
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url            = 'https://github.com/schollz/croc/releases/download/v11.7.5/croc_v11.7.5_Windows-32bit.zip'
  url64bit       = 'https://github.com/schollz/croc/releases/download/v11.7.5/croc_v11.7.5_Windows-64bit.zip'
  checksum       = '9a536a530252a10041db69c1c84367c2292481e498060d7752f9622198c7b5a6'
  checksum64     = '5cf2b6903f8eff22d4f75d565a012380c6af6d7e91ea1c441bcf34d213cd0372'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsDir
}

Install-ChocolateyZipPackage @packageArgs

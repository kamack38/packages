$ErrorActionPreference = 'Stop';

$packageName = $env:chocolateyPackageName
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"



$packageArgs = @{
  packageName    = $packageName
  url            = 'https://github.com/mvdan/sh/releases/download/v3.15.0/shfmt_v3.15.0_windows_386.exe'
  url64bit       = 'https://github.com/mvdan/sh/releases/download/v3.15.0/shfmt_v3.15.0_windows_amd64.exe'
  checksum       = '709ffb287cd4ca76c1e807c3aa11b1c9845f95a20461ce3cb1389681311b3e29'
  checksum64     = '78a8d36b2e43fb791f47e34a8185f0252da0111dba89f86bc66482d0815859a5'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  fileFullPath   = (Join-Path $toolsDir 'shfmt.exe')
}

Get-ChocolateyWebFile @packageArgs

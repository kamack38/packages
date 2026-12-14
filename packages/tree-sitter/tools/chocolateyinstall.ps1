$ErrorActionPreference = 'Stop';

$version = $env:chocolateyPackageVersion
$packageName = $env:chocolateyPackageName
$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"



$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url            = 'https://github.com/tree-sitter/tree-sitter/releases/download/v0.27.3/tree-sitter-windows-x86.gz'
  url64bit       = 'https://github.com/tree-sitter/tree-sitter/releases/download/v0.27.3/tree-sitter-windows-x64.gz'
  checksum       = '608a8548c4d039ee6b09574dc481457565aee8c56f21f24a98be754a20cfa111'
  checksum64     = 'a4f2bfb505eb1eb0bbf77fcc18201208f29eda3302c33d0177e19e990e2efbf6'
  checksumType   = 'sha256'
  checksumType64 = 'sha256'
  unzipLocation  = $toolsDir
}

Install-ChocolateyZipPackage @packageArgs

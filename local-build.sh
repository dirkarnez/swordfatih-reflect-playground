#!/bin/bash

export PATH="/usr/local/bin:/usr/bin:/bin:/mingw64/bin" # windows, double confirmed
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" # linux, double confirmed
export PATH="$PATH:$(cygpath -u $USERPROFILE)/Downloads/winlibs-x86_64-posix-seh-gcc-11.2.0-mingw-w64-9.0.0-r1/mingw64/bin"
export PATH="$PATH:$(cygpath -u $USERPROFILE)/Downloads/cmake-3.26.1-windows-x86_64/bin"
export PATH="$PATH:$(cygpath -u $USERPROFILE)/Downloads/python-3.10.8-amd64-portable"

echo "User: $(whoami) UID: $(id -u) GID: $(id -g)"



SET PATH=^
%DOWNLOADS_DIR%\PortableGit\bin;^
%DOWNLOADS_DIR%\winlibs-x86_64-posix-seh-gcc-11.2.0-mingw-w64-9.0.0-r1\mingw64;^
%DOWNLOADS_DIR%\winlibs-x86_64-posix-seh-gcc-11.2.0-mingw-w64-9.0.0-r1\mingw64\bin;^
%DOWNLOADS_DIR%\cmake-3.29.3-windows-x86_64\cmake-3.29.3-windows-x86_64\bin;

@REM set PATH=^
@REM D:\Softwares\winlibs-x86_64-posix-seh-gcc-11.2.0-mingw-w64-9.0.0-r1\mingw64;^
@REM D:\Softwares\winlibs-x86_64-posix-seh-gcc-11.2.0-mingw-w64-9.0.0-r1\mingw64\bin;^
@REM D:\Softwares\cmake-3.23.0-rc1-windows-x86_64\bin;

cmake.exe -G"MinGW Makefiles" ^
-DCMAKE_BUILD_TYPE=Debug ^
-Dportaudio_DIR="%DOWNLOADS_DIR_LINUX%/portaudio-v19.7.0-winlibs-x86_64-posix-seh-gcc-11.2.0-mingw-w64-9.0.0-r1/lib/cmake/portaudio" ^
-B./cmake-build &&^
cd cmake-build &&^
cmake --build . &&^
echo "Successful build"
pause

FILESEXTRAPATHS:append := ":${THISDIR}/qtbase"
SRC_URI += "\
    file://0001-Add-win32-oe-g-platform.patch \
    file://0003-fix-extra-if-for-brg-endian-sw64.patch \
"

XPLATFORM = "win32-oe-g++"

QT_CONFIG_FLAGS = " \
    -static \
    -silent \
    -no-pch \
    -pkg-config \
    ${PACKAGECONFIG_CONFARGS} \
"

INSANE_SKIP:${PN} += "staticdev"

fakeroot do_generate_qt_environment_file:append() {
    mkdir -p ${D}${SDKPATHNATIVE}/environment-setup.d/
    script=${D}${SDKPATHNATIVE}/environment-setup.d/qt5.bat

    cat > $script <<EOF
set OE_QMAKE_CC=%CC%
set OE_QMAKE_CXX=%CXX%
set OE_QMAKE_LINK=%CXX%
set OE_QMAKE_CFLAGS=%CFLAGS%
set OE_QMAKE_CXXFLAGS=%CXXFLAGS%
set OE_QMAKE_LDFLAGS=%LDFLAGS%
set OE_QMAKE_AR=%AR%
set OE_QMAKE_OBJCOPY=%OBJCOPY%
set OE_QMAKE_STRIP=%STRIP%

@echo off & setlocal enabledelayedexpansion
set "QTCFG_MARK_SDKROOT_NATIVE=@SDKROOT_NATIVE@"
set "QTCFG_MARK_SDKROOT_TARGET=@SDKROOT_TARGET@"
set "QTCFG_VALUE_SDKROOT_NATIVE=%OECORE_NATIVE_SYSROOT:\=\\\\%"
set "QTCFG_VALUE_SDKROOT_TARGET=%OECORE_TARGET_SYSROOT:\=\\\\%"
set "QTCFG_FILE=%OECORE_NATIVE_SYSROOT%\\usr\\bin\\qt.conf"
set "QTCFG_TMP=%QTCFG_FILE%.tmp"
(for /f "usebackq delims=" %%L in ("%QTCFG_FILE%") do (
    set "line=%%L"
    set "line=!line:%QTCFG_MARK_SDKROOT_NATIVE%=%QTCFG_VALUE_SDKROOT_NATIVE%!"
    set "line=!line:%QTCFG_MARK_SDKROOT_TARGET%=%QTCFG_VALUE_SDKROOT_TARGET%!"
    echo(!line!
)) > "%QTCFG_TMP%"
move /y "%QTCFG_TMP%" "%QTCFG_FILE%"
@echo on
endlocal

set QT_CONF_PATH=%OECORE_NATIVE_SYSROOT%\\usr\\bin\\qt.conf
for /f "delims=" %%i in ('qmake -query QT_INSTALL_LIBS') do set "OE_QMAKE_LIBDIR_QT=%%i"
set "OE_QMAKE_LIBDIR_QT=%OE_QMAKE_LIBDIR_QT:/=\\%"
for /f "delims=" %%i in ('qmake -query QT_INSTALL_HEADERS') do set "OE_QMAKE_INCDIR_QT=%%i"
set "OE_QMAKE_INCDIR_QT=%OE_QMAKE_INCDIR_QT:/=\\%"
set OE_QMAKE_MOC=%OECORE_NATIVE_SYSROOT%\\usr\\bin\\moc
set OE_QMAKE_UIC=%OECORE_NATIVE_SYSROOT%\\usr\\bin\\uic
set OE_QMAKE_RCC=%OECORE_NATIVE_SYSROOT%\\usr\\bin\\rcc
set OE_QMAKE_QDBUSCPP2XML=%OECORE_NATIVE_SYSROOT%\\usr\\bin\\qdbuscpp2xml
set OE_QMAKE_QDBUSXML2CPP=%OECORE_NATIVE_SYSROOT%\\usr\\bin\\qdbusxml2cpp
for /f "delims=" %%i in ('qmake -query QT_INSTALL_LIBS') do set "OE_QMAKE_QT_CONFIG=%%i\\mkspecs\\qconfig.pri"
set "OE_QMAKE_QT_CONFIG=%OE_QMAKE_QT_CONFIG:/=\\%"
set OE_QMAKE_PATH_HOST_BINS=%OECORE_NATIVE_SYSROOT%\\usr\\bin
for /f "delims=" %%i in ('qmake -query QT_INSTALL_LIBS') do set "QMAKESPEC=%%i\\mkspecs\\linux-oe-g++"
set "QMAKESPEC=%QMAKESPEC:/=\\%"
EOF

    mkdir -p ${D}${SDKPATHNATIVE}/usr/bin
    script=${D}${SDKPATHNATIVE}/usr/bin/qt.conf
    cat > $script <<EOF
[Paths]
Prefix = \\\\usr
Headers = \\\\usr\\\\include
Libraries = \\\\usr\\\\lib
ArchData = \\\\usr\\\\lib
Data = \\\\usr\\\\share
Binaries = \\\\usr\\\\bin
LibraryExecutables = \\\\usr\\\\lib\\\\libexec
Plugins = \\\\usr\\\\lib\\\\plugins
Qml2Imports = \\\\usr\\\\lib\\\\qml
Translations = \\\\usr\\\\share\\\\translations
Documentation = \\\\usr\\\\share\\\\doc
Settings = \\\\etc
Examples = \\\\usr\\\\share\\\\examples
Tests = \\\\usr\\\\share\\\\tests
HostPrefix = @SDKROOT_NATIVE@
HostData = @SDKROOT_TARGET@\\\\usr\\\\lib
HostBinaries = @SDKROOT_NATIVE@\\\\usr\\\\bin
HostLibraries = @SDKROOT_NATIVE@\\\\usr\\\\lib
Sysroot = @SDKROOT_TARGET@
EOF
}


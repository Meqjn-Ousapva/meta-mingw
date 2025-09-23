FILESEXTRAPATHS:append := ":${THISDIR}/qtbase"
SRC_URI += "\
    file://0001-Add-win32-oe-g-platform.patch \
    file://0002-FIX-_FILE_ID_INFO-compile-error.patch \
"

XPLATFORM = "win32-oe-g++"

QT_CONFIG_FLAGS = " \
    -static \
    -silent \
    -no-pch \
    -pkg-config \
    ${PACKAGECONFIG_CONFARGS} \
"

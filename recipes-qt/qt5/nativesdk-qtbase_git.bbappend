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

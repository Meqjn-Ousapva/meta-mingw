FILESEXTRAPATHS:append := ":${THISDIR}/qtbase"
SRC_URI += "\
    file://0001-Add-win32-oe-g-platform.patch \
"

XPLATFORM = "win32-oe-g++"
OE_QMAKE_PLATFORM_NATIVE = "linux-g++"
EXTRA_OEMAKE = " \
    OE_QMAKE_WINDRES='${OE_QMAKE_WINDRES}' \
"
export OE_QMAKE_WINDRES= "${WINDRES}"
INSANE_SKIP:${PN} += "already-stripped file-rdeps"


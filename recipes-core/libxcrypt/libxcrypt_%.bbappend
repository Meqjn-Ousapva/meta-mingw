FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI:append:mingw32 = "file://0001-Fix-for-compilation-on-Windows.patch \
                          file://0001-lib-util-get-random-bytes.c-fixed-conversion-error-w.patch \
"

CFLAGS:append:class-nativesdk:mingw32 = " -Wno-pedantic"

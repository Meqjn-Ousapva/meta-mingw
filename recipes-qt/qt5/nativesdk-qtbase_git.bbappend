FILESEXTRAPATHS:append := ":${THISDIR}/qtbase"
SRC_URI += "\
    file://0001-Add-win32-oe-g-platform.patch \
    file://host-mingw.patch \
    file://aarch64-oe.patch  \
"

#XPLATFORM = "linux-aarch64-gnu-g++"
#OE_QMAKE_PLATFORM_NATIVE = "win32-oe-g++"
#EXTRA_OEMAKE = " \
#    OE_QMAKE_WINDRES='${OE_QMAKE_WINDRES}' \
#"
do_configure() {
    # Regenerate header files when they are included in source tarball
    # Otherwise cmake files don't set PRIVATE_HEADERS correctly
    rm -rf ${S}/include
    mkdir -p ${S}/.git || true

    ${S}/configure -v \
        -${QT_EDITION} -confirm-license \
        -sysroot ${STAGING_DIR_TARGET} \
        -static \
        -no-gcc-sysroot \
        -system-zlib \
        -dbus-runtime \
        -no-accessibility \
        -no-cups \
        -no-sql-mysql \
        -no-sql-sqlite \
        -no-opengl \
        -no-xcb \
        -no-feature-bearermanagement \
        -no-icu \
        -verbose \
        -release \
        -prefix ${OE_QMAKE_PATH_PREFIX} \
        -bindir ${OE_QMAKE_PATH_BINS} \
        -libdir ${OE_QMAKE_PATH_LIBS} \
        -datadir ${OE_QMAKE_PATH_DATA} \
        -sysconfdir ${OE_QMAKE_PATH_SETTINGS} \
        -docdir ${OE_QMAKE_PATH_DOCS} \
        -headerdir ${OE_QMAKE_PATH_HEADERS} \
        -archdatadir ${OE_QMAKE_PATH_ARCHDATA} \
        -libexecdir ${OE_QMAKE_PATH_LIBEXECS} \
        -plugindir ${OE_QMAKE_PATH_PLUGINS} \
        -qmldir ${OE_QMAKE_PATH_QML} \
        -translationdir ${OE_QMAKE_PATH_TRANSLATIONS} \
        -testsdir ${OE_QMAKE_PATH_TESTS} \
        -hostbindir ${OE_QMAKE_PATH_HOST_BINS} \
        -hostdatadir ${OE_QMAKE_PATH_HOST_DATA} \
        -external-hostbindir ${OE_QMAKE_PATH_EXTERNAL_HOST_BINS} \
        -no-glib \
        -no-iconv \
        -silent \
        -nomake examples \
        -nomake tests \
        -no-compile-examples \
        -platform win32-oe-g++ \
        -xplatform win32-oe-g++ \
        -device-option OE_QMAKE_SYSROOT=${RECIPE_SYSROOT} \
        ${QT_CONFIG_FLAGS}
}

export OE_QMAKE_WINDRES= "${WINDRES}"

PATH:prepend = "${STAGING_DIR_NATIVE}/usr/bin/aarch64-oe-linux/:"
DEPENDS += " gcc-cross-canadian-aarch64 "
RDEPENDS:${PN} += " gcc-cross-canadian-aarch64 "

INSANE_SKIP:${PN} += "already-stripped file-rdeps staticdev"


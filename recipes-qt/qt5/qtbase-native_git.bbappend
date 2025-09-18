FILESEXTRAPATHS:append := ":${THISDIR}/qtbase"
SRC_URI += "\
    file://0001-Add-win32-oe-g-platform.patch \
    file://host-mingw.patch \
    file://aarch64-oe.patch  \
"
#QT_CONFIG_FLAGS = " \
#    -sysroot ${STAGING_DIR_NATIVE} \
#    -L${STAGING_LIBDIR_NATIVE} \
#    -static \
#    -no-gcc-sysroot \
#    -qt-pcre \
#    -qt-doubleconversion \
#    -no-accessibility \
#    -no-cups \
#    -no-sql-mysql \
#    -no-sql-sqlite \
#    -no-sql-psql \
#    -no-opengl \
#    -no-vulkan \
#    -no-xcb \
#    -no-icu \
#    -verbose \
#    -release \
#    -prefix ${OE_QMAKE_PATH_PREFIX} \
#    -hostprefix ${OE_QMAKE_PATH_PREFIX} \
#    -bindir ${OE_QMAKE_PATH_BINS} \
#    -hostbindir ${OE_QMAKE_PATH_BINS} \
#    -libdir ${OE_QMAKE_PATH_LIBS} \
#    -hostlibdir ${OE_QMAKE_PATH_LIBS} \
#    -headerdir ${OE_QMAKE_PATH_HEADERS} \
#    -archdatadir ${OE_QMAKE_PATH_ARCHDATA} \
#    -datadir ${OE_QMAKE_PATH_DATA} \
#    -hostdatadir ${QMAKE_MKSPEC_PATH_NATIVE} \
#    -docdir ${OE_QMAKE_PATH_DOCS} \
#    -sysconfdir ${OE_QMAKE_PATH_SETTINGS} \
#    -no-glib \
#    -no-iconv \
#    -silent \
#    -nomake examples \
#    -nomake tests \
#    -no-rpath \
#    -no-feature-linkat \
#    -platform linux-g++ \
#    -xplatform win32-g++ \
#    ${PACKAGECONFIG_CONFARGS} \
#"
#
#do_install() {
#    # Fix install paths for all
#    find . -name "Makefile*" | xargs sed -i "s,(INSTALL_ROOT)${STAGING_DIR_NATIVE}${STAGING_DIR_NATIVE},(INSTALL_ROOT)${STAGING_DIR_NATIVE},g"
#
#    oe_runmake install INSTALL_ROOT=${D}
#
#}
#
#PATH:prepend = "${STAGING_DIR_NATIVE}/usr/bin/x86_64-w64-mingw32/:"
#DEPENDS += " gcc-cross-canadian-aarch64 "
#RDEPENDS:${PN} += " gcc-cross-canadian-aarch64 "

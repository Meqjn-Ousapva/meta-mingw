EXTRA_QMAKEVARS_POST:class-nativesdk += " -spec win32-oe-g++ "
# moc cannot generate correct moc_qqmldebugconnector_p.cpp, disable qml-debug
EXTRA_QMAKEVARS_CONFIGURE += " -no-qml-debug "


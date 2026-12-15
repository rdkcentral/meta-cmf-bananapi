FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

SRC_URI += "file://0001-bpi-support-commonutilities.patch"

CFLAGS:append += " -D_PLATFORM_BANANAPI_R4_ "

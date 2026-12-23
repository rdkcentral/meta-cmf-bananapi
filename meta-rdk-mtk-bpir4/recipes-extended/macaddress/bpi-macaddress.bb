SUMMARY = "Update the MAC address"

LICENSE="Apache-2.0"
LIC_FILES_CHKSUM = "file://LICENSE;md5=175792518e4ac015ab6696d16c4f607e"

inherit autotools ${@bb.utils.contains_any("DISTRO_FEATURES", "kirkstone wrynose", "python3native", "pythonnative", d)}  systemd

SRC_URI = "git://github.com/anandhkr-plume/broadband-utils;protocol=https;branch=WPS_Onboard;destsuffix=${BPN}-${PV}"

S = "${UNPACKDIR}/${PN}-${PV}"
PV = "1.0.0"
SRCREV = "44e211368a5828080411cfb1337385174e26f1af"

CXXFLAGS:append = "  -DAARCH64_BUILD"
CXXFLAGS:append = "  ${@bb.utils.contains_any('DISTRO_FEATURES', 'EasyMesh', bb.utils.contains_any('DISTRO_FEATURES', 'em_extender', ' -D_EM_EXT_BUILD_ -D_EM_BUILD_ ',' -D_EM_BUILD_ ', d), ' ', d)}"

CXXFLAGS:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'em_wps_support', ' -DUWM_CTRL_WPS_SUPPORT', '', d)}"

do_configure[noexec] = "1"

do_compile() {
	${CXX} ${S}/rdkb-bpi-mac/source/*.cpp ${LDFLAGS} ${CXXFLAGS} -I ${S}/rdkb-bpi-mac//include -o rdkb-bpi-mac
}

do_install() {
	install -d ${D}${bindir}
	install -m 0755 rdkb-bpi-mac ${D}${bindir}/rdkb-bpi-mac
}

include ccsp_common_bananapi.inc
inherit breakpad-wrapper

CFLAGS_aarch64_append = "-Werror=format-truncation=1 -DDHCPV6_CLIENT_DIBBLER -DDHCPV4_CLIENT_UDHCPC -DUDHCPC_RUN_IN_BACKGROUND"
CFLAGS:aarch64:append = "-Werror=format-truncation=1"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin','halinterface','',d)}"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin','hal-bridgeutil','',d)}"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin','breakpad','',d)}"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin','breakpad-wrapper','',d)}"
DEPENDS += "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin','ovs-agent','',d)}"

CFLAGS += " -DDHCPV4_CLIENT_UDHCPC -DDHCPV6_CLIENT_DIBBLER -DUDHCPC_RUN_IN_BACKGROUND"
EXTRA_OECONF += "${@bb.utils.contains('DISTRO_FEATURES', 'bridgeUtilsBin', ' --enable-bridgeUtilsBin=yes ', '', d)}"

CFLAGS:append = " ${@bb.utils.contains('DISTRO_FEATURES', 'OneWifi', '-DRDK_ONEWIFI', '', d)}"
LDFLAGS:append = "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin',' -lOvsAgentApi ',' ',d)}"

BREAKPAD_BIN:append = "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin','bridgeUtils','',d)}"

# generating minidumps

PACKAGECONFIG:append = "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin','breakpad',' ',d)}"
PACKAGECONFIG:remove:wrynose = "${@bb.utils.contains('DISTRO_FEATURES','bridgeUtilsBin','breakpad',' ',d)}"

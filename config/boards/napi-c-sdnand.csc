# NAPI-C with SD NAND

source "${SRC}/config/boards/napi-c.csc"

BOARD_NAME="NAPI-C SD NAND"
BOOT_FDT_FILE="rockchip/rk3308-napi-c-sdnand.dtb"
BOOTPATCHDIR+=" v2024.10/board_napi-c"

INSTALL_HEADERS="no"
PACKAGE_LIST_BOARD_REMOVE+=" python3-pip git make cmake gcc build-essential flex bison libssl-dev pkg-config \
	automake dkms libnl-3-dev libnl-genl-3-dev libwrap0-dev pahole apt-file"

function post_post_debootstrap_tweaks__napi_c_sdnand_clean_apt_lists() {
	run_host_command_logged rm -rf "${SDCARD:?}/var/lib/apt/lists"
}

function post_post_debootstrap_tweaks__napi_c_sdnand_prune_firmware() {
	run_host_command_logged mkdir -p "${SDCARD:?}/etc/dpkg/dpkg.cfg.d"
	cat > "${SDCARD}/etc/dpkg/dpkg.cfg.d/01-napi-c-sdnand-firmware" <<- 'EOF'
		path-exclude=/lib/firmware/qcom
		path-exclude=/lib/firmware/qcom/*
		path-exclude=/usr/lib/firmware/qcom
		path-exclude=/usr/lib/firmware/qcom/*
	EOF
	run_host_command_logged rm -rf "${SDCARD}/lib/firmware/qcom" "${SDCARD}/usr/lib/firmware/qcom"
}

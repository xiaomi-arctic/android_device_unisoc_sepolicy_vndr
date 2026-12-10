#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

UNISOC_SEPOLICY_PATH := device/unisoc/sepolicy_vndr

# Vendor policy for the Unisoc platform HALs and daemons.
BOARD_VENDOR_SEPOLICY_DIRS += $(UNISOC_SEPOLICY_PATH)/vendor

# Unisoc system_ext public types the stock vendor policy uses, with their frozen API-33 copy for the mapping.
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += $(UNISOC_SEPOLICY_PATH)/system_ext/public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(UNISOC_SEPOLICY_PATH)/system_ext/private
# Unisoc IMS (ims_bridged, IMS binder services).
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(UNISOC_SEPOLICY_PATH)/system_ext/ims
BOARD_SYSTEM_EXT_SEPOLICY_PREBUILT_DIRS += $(UNISOC_SEPOLICY_PATH)/system_ext

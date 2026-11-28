# ---- CMLYQ706X (CUCC VS010 / LYW-30M) - MP02.1 / machid 0x8040000 ----
# Reuses h3c_magic-qsdk (H3C FIT + UBI squashfs), raw .ubi image is emitted so the
# device can be flashed from a rescue-page U-Boot that expects UBI# at offset 0.
define Device/h3c_magic_cmlyq706x
	$(call Device/h3c_magic-qsdk)
	DEVICE_MODEL := CMLYQ706X
	H3C_FIT_CONFIGS = config@mp02.1=ipq5018-magic-cmlyq706x
	DEVICE_DTS := ipq5018-magic-cmlyq706x
	DEVICE_DTS_CONFIG := config@mp02.1
	IMAGES += cmlyq706x-ubi.ubi
	IMAGE/cmlyq706x-ubi.ubi := append-ubi
endef
TARGET_DEVICES += h3c_magic_cmlyq706x

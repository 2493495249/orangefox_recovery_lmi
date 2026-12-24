# OrangeFox Recovery R12.0_3 for Redmi K30 Pro / POCO F2 Pro (lmi)

基于最新 OrangeFox `fox_12.1` 源码（R12.0）和 Sponmer 的 lmi 设备树构建，使用 E404 R15 内核、DTB、DTBO。

## 相对 R12.0_2 的功能改动

- 启用 MiSans 字体（`FOX_USE_MISANS_FONTS=1`）：修正中文界面字体显示
- 启用双击唤醒（`FOX_NO_BLANK_DT2W=1`，配合已有的 `TW_NO_SCREEN_BLANK`）
- 启用 App Manager（`FOX_ENABLE_APP_MANAGER=1`）
- 解密后不重启启动流程（`OF_NO_RELOAD_AFTER_DECRYPTION=1`）
- 默认时区设为 `CST-8`（中国标准时间）
- `OF_DEFAULT_KEYMASTER_VERSION=4.1`（兼容较新 ROM 的 keymaster）
- 版本号提升为 R12.0_3（`FOX_MAINTAINER_PATCH_VERSION=3`）

保留原有 lmi 适配：A-only 动态分区、FBE v2 解密、`TW_INPUT_BLACKLIST="hbtp_vm"` 触摸修复、独立 recovery 分区等。

## 刷入

```bash
fastboot flash recovery OrangeFox-R12.0_3-Beta-lmi.img
fastboot reboot recovery
```

lmi 有独立 `recovery` 分区，刷 `recovery`，不要刷 `boot`。

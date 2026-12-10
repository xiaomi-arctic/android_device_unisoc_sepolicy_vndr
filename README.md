# Unisoc vendor SELinux policy

Shared policy for devices running a stock Unisoc vendor (ums9230 / T7250 platform: modem, WCN, GNSS,
camera, codec2, Trusty, UFS labels, ...). Device trees include it from their BoardConfig:

```
include device/unisoc/sepolicy_vndr/SEPolicy.mk
```

| Dir | Partition | What |
|---|---|---|
| `vendor/` | vendor | Unisoc platform domains, types and contexts. |
| `system_ext/public/` | system_ext | Unisoc system_ext public types the stock vendor policy uses. |
| `system_ext/prebuilts/api/33.0/` | system_ext | Frozen API-33 copy of those types, for the compat mapping. |
| `system_ext/private/` | system_ext | Their private rules and compat maps. |
| `system_ext/ims/` | system_ext | Unisoc IMS (ims_bridged, IMS binder services). |

Device- or OEM-specific labels and rules belong in the device tree, which may use the types
declared here; this repo must not name anything a device tree declares.

## Conventions
- One `<domain>.te` per source domain. Types that belong to a domain (`X`, `X_exec`, `X_tmpfs`) are
  declared in its file; the others are in `attributes.te`, `device.te`, `file.te`, `property.te`,
  `service.te` and `hwservice.te`.
- Rules the stock Android 13 policy did not have sit under a `# A16 (not granted by stock):` comment
  with the reason they were added (the denial they fix).

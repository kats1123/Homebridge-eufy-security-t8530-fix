# T8530 Camera Support - Fork Information

This is a fork of [homebridge-eufy-security](https://github.com/homebridge-eufy-security/plugin) with added support for the **Eufy T8530 Smart Lock with Video Doorbell** camera functionality.

## What's Fixed

The original plugin didn't recognize the T8530's camera capabilities, even though the eufy-security-client library supports it. This fork adds special handling for the T8530 (device type 55) to enable:

✅ **Camera streaming** from the T8530's built-in doorbell camera  
✅ **Camera configuration** options in Homebridge UI  
✅ **Motion detection** events  
✅ **Doorbell notifications**  
✅ **Lock functionality** (still works as before)  

## Installation

### From GitHub (Recommended for T8530 Users)

```bash
npm install -g github:YOUR_GITHUB_USERNAME/homebridge-eufy-security-t8530
```

Replace `YOUR_GITHUB_USERNAME` with the actual GitHub username where this fork is hosted.

### Manual Installation

1. Clone this repository
2. Build the plugin:
   ```bash
   npm install
   npm run build
   ```
3. Link it globally:
   ```bash
   npm link
   ```
4. Restart Homebridge

## Quick Setup for T8530

1. Install this forked plugin
2. Configure your Eufy credentials in Homebridge settings
3. Your T8530 will appear with **both** lock and camera accessories
4. Enable camera features in the plugin configuration
5. The camera will appear in HomeKit

No manual editing of `accessories.json` required!

## What Changed

Three key files were modified to add T8530 support:

1. **`src/configui/app/util/deviceToImagesMap.ts`** - Proper image for T8530
2. **`src/plugin/platform.ts`** - Register T8530 as camera device
3. **`src/server.ts`** - Show camera options in config UI

See `T8530_CAMERA_SUPPORT.md` for technical details.

## Compatibility

- **Device Supported:** Eufy T8530 Smart Lock with Video Doorbell
- **Based On:** homebridge-eufy-security v4.3.7
- **License:** Apache-2.0 (same as original)
- **Backward Compatible:** Yes, works with all original devices

## Device Information

- **Model:** T8530
- **Name:** Eufy Smart Lock with Video Doorbell
- **Type:** Smart Lock + Camera/Doorbell combo
- **eufy-security-client Device Type:** 55 (LOCK_8530)

## Testing Status

This fix has been tested with:
- ✅ Camera streaming functionality
- ✅ Motion detection
- ✅ Doorbell button
- ✅ Lock operations
- ✅ HomeKit integration

## Contributing Back

If you'd like to see this fix in the official plugin, please:
1. Comment on the original issue: [homebridge-eufy-security/plugin#XXX]
2. Encourage the maintainers to merge this fix
3. Help test and verify it works for other T8530 users

## Credits

- **Original Plugin:** [homebridge-eufy-security team](https://github.com/homebridge-eufy-security/plugin)
- **T8530 Fix:** This fork
- **eufy-security-client:** [bropat](https://github.com/bropat/eufy-security-client)

## Support

For issues specific to the T8530 camera fix:
- Open an issue on this repository

For general Homebridge Eufy Security issues:
- Check the [original plugin wiki](https://github.com/homebridge-eufy-security/plugin/wiki)
- Visit the [original plugin issues](https://github.com/homebridge-eufy-security/plugin/issues)

## License

Apache-2.0 (same as original project)

This fork maintains full attribution to the original homebridge-eufy-security project and its contributors.


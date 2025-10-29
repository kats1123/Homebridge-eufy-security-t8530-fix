# T8530 Camera Support - Fix Summary

## Problem Fixed
The Eufy T8530 (Smart Lock with Video Doorbell) was not working as a camera in Homebridge, even though the eufy-security-client library indicates full support for video streaming.

## Files Modified

### 1. src/configui/app/util/deviceToImagesMap.ts
**Change:** Updated device image mapping for T8530
- Separated device type 55 from generic lock image
- Now uses the correct image: `smartlock_video_t8530_large.jpg`
- Added descriptive comment explaining it's a Smart Lock with Video Doorbell/Camera

### 2. src/plugin/platform.ts
**Changes:** Added T8530 recognition as camera device in 2 locations

#### Location 1: `defineAccessory()` method (line ~470)
- Updated camera detection logic to include device type 55
- Ensures T8530 devices get the CAMERA category in HomeKit

#### Location 2: `register_device()` method (line ~726)
- Modified device registration to create CameraAccessory for T8530
- Added comment explaining the special handling

### 3. src/server.ts
**Change:** Updated config UI device recognition (line ~322)
- Modified `isCamera` property to include device type 55
- Ensures T8530 shows camera options in plugin settings UI
- Added comment documenting the special case

## How It Works

The T8530 is device type 55 (`LOCK_8530`), which is classified as a lock by the eufy-security-client library. However, since it's actually a Smart Lock with an integrated Video Doorbell, we added special handling:

```typescript
// Before (didn't work for T8530):
isCamera: device.isCamera()

// After (works for T8530):
isCamera: device.isCamera() || deviceType === 55
```

This change is applied in 3 key locations to ensure:
1. The UI shows camera configuration options
2. HomeKit recognizes it as a camera
3. The CameraAccessory class is instantiated for T8530 devices

## Expected Behavior After Fix

Users with T8530 devices should now experience:

✅ Camera settings visible in plugin configuration UI
✅ Video streaming functionality enabled
✅ Motion detection events
✅ Doorbell ring notifications
✅ Camera controls in HomeKit
✅ Lock functionality still works (dual accessory)

## Installation/Testing Instructions

1. **Build the plugin:**
   ```bash
   npm install
   npm run build
   ```

2. **Restart Homebridge:**
   - Stop Homebridge
   - Clear cached accessories (optional but recommended)
   - Start Homebridge

3. **Verify T8530 is recognized:**
   - Open Homebridge plugin settings
   - Find your T8530 device
   - Confirm camera settings are now available
   - Check HomeKit app for camera tile

4. **Test functionality:**
   - Open camera view in HomeKit
   - Verify video stream loads
   - Test motion detection
   - Test doorbell button
   - Verify lock still works

## Technical Details

- **Device Type:** 55
- **Device Name:** LOCK_8530
- **Product:** Eufy Smart Lock with Video Doorbell
- **Model:** T8530
- **Category:** Both LOCK and CAMERA

## Compatibility Notes

- This fix is backward compatible with existing installations
- T8530 devices will now appear as both a lock AND a camera in HomeKit
- If eufy-security-client later updates to properly identify T8530 as a camera, this code will continue to work (redundant but harmless)
- No breaking changes for other device types

## Related Issues

This fix resolves the GitHub issue where users reported:
- T8530 not showing video feed
- Camera settings not appearing in config
- Manual edit of `accessories.json` required but didn't work

## Rollback

If issues occur, revert these three files:
- `src/configui/app/util/deviceToImagesMap.ts`
- `src/plugin/platform.ts`
- `src/server.ts`

Look for comments containing "Device type 55" or "LOCK_8530" to identify the changes.


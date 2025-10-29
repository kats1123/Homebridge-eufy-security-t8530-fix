# T8530 Camera Support Fix

## Issue
The Eufy T8530 (Smart Lock with Video Doorbell) was not being recognized as a camera device, preventing users from accessing camera/video streaming features even though the eufy-security-client library indicates full support for this device.

## Root Cause
The T8530 is assigned device type 55 (`LOCK_8530`) in the eufy-security-client library, which classifies it as a lock device. However, the T8530 is actually a Smart Lock with an integrated Video Doorbell/Camera, so it needs to function as both a lock AND a camera.

The plugin was relying solely on the `device.isCamera()` method from eufy-security-client, which was returning `false` for device type 55.

## Solution
Added special handling for device type 55 (T8530) throughout the plugin to ensure it's recognized as having camera capabilities:

### Changes Made

1. **src/configui/app/util/deviceToImagesMap.ts**
   - Separated device type 55 from other lock types
   - Assigned the correct image: `smartlock_video_t8530_large.jpg`
   - Added descriptive comment: `LOCK_8530 (Smart Lock with Video Doorbell/Camera)`

2. **src/plugin/platform.ts** (2 locations)
   - **defineAccessory()**: Updated camera detection to include device type 55
   - **register_device()**: Modified registration logic to create CameraAccessory for T8530 devices
   - Added comments explaining the special handling

3. **src/server.ts**
   - Updated the `isCamera` property assignment to include device type 55
   - Added comment documenting the special case

## Result
T8530 devices will now:
- Be recognized as camera devices in HomeKit
- Show camera configuration options in the plugin settings UI
- Support video streaming and camera-related features
- Still maintain lock functionality (as device type 55 is still recognized as a lock)

## Device Type Reference
- Device Type: 55
- Device Name: `LOCK_8530`
- Product: Eufy Smart Lock with Video Doorbell
- Model: T8530

## Testing
Users with T8530 devices should now be able to:
1. See camera settings in the plugin configuration UI
2. Enable camera features without manually editing `accessories.json`
3. Access video streams from the T8530's doorbell camera
4. Receive motion detection and doorbell ring notifications
5. Continue using lock functionality

## Notes
- The T8530 is treated as BOTH a lock and a camera, so both accessories will be created
- This fix works around the limitation in eufy-security-client's `isCamera()` method by explicitly checking for device type 55
- If eufy-security-client updates their library to properly identify T8530 as a camera, this workaround will still function correctly (redundant but harmless)


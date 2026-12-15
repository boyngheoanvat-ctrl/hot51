# Room Preview Demo

Standalone UIKit library for an iOS app you own. The switch shows or hides fictional sample rows. No hooks, third-party app integration, network requests, entitlement changes or access-control bypass.

## Build

GitHub Actions builds an arm64 iPhoneOS dynamic library. Open Actions and select the build run, then download the RoomPreview-arm64 artifact if the build succeeds.

For local compilation on macOS with Xcode installed, run:

```sh
make -C demo
```

The output is demo/dist/RoomPreview.dylib. This is not an IPA or a standalone installable application. A legitimate iOS host app needs normal supported embedding, signing and provisioning. The library exports RoomPreviewCreateController, which creates a sample screen when called explicitly by the host on the main thread. It does not auto-load or modify any other application.

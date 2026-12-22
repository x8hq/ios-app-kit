#!/bin/sh
# Builds an unsigned build/NAME.ipa without an Xcode project. Run it from the folder of the app,
# on macOS with Xcode: sh Kit/build.sh. NAME is the CFBundleExecutable of Info.plist.
set -eu
KIT=$(dirname "$0")
NAME=$(/usr/libexec/PlistBuddy -c "Print CFBundleExecutable" Info.plist)
APP="build/Payload/$NAME.app"
rm -rf build
mkdir -p "$APP"
SDK_VERSION=$(xcrun --sdk iphoneos --show-sdk-version)
xcrun --sdk iphoneos swiftc -parse-as-library -swift-version 5 -O \
    -target arm64-apple-ios16.0 \
    -o "$APP/$NAME" $(find Sources "$KIT/Sources" -name "*.swift")
cp Info.plist "$APP/Info.plist"
cp "$KIT"/Fonts/* "$APP/"
xcrun actool Assets.xcassets --compile "$APP" --platform iphoneos \
    --minimum-deployment-target 16.0 --app-icon AppIcon \
    --target-device iphone --target-device ipad \
    --output-partial-info-plist build/icons.plist
/usr/libexec/PlistBuddy -c "Merge build/icons.plist" "$APP/Info.plist"
plutil -replace DTPlatformName -string iphoneos "$APP/Info.plist"
plutil -replace DTPlatformVersion -string "$SDK_VERSION" "$APP/Info.plist"
plutil -replace DTSDKName -string "iphoneos$SDK_VERSION" "$APP/Info.plist"
plutil -lint "$APP/Info.plist"
ls -la "$APP"
cd build
zip -qr "$NAME.ipa" Payload
ls -l "$NAME.ipa"

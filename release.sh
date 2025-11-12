# Define your framework name and scheme
PROJECT="AudioKit/iOS/AudioKit For iOS.xcodeproj"
FRAMEWORK_NAME="AudioKit"
SCHEME_NAME="AudioKit-iOS"

BUILD_CMD="/Applications/Xcode-16.3.app/Contents/Developer/usr/bin/xcodebuild"

rm -rf ./build

# Archive for iOS Devices
${BUILD_CMD} archive \
  -project "${PROJECT}" \
  -scheme ${SCHEME_NAME} \
  -destination "generic/platform=iOS" \
  -archivePath "./build/${FRAMEWORK_NAME}-iOS.xcarchive" \
  SKIP_INSTALL=NO \
  BUILD_LIBRARY_FOR_DISTRIBUTION=YES

# Archive for iOS Devices
${BUILD_CMD} archive \
  -project "${PROJECT}" \
  -scheme ${SCHEME_NAME} \
  -destination "generic/platform=iOS Simulator" \
  -archivePath "./build/${FRAMEWORK_NAME}-iOS-Simulator.xcarchive" \
  SKIP_INSTALL=NO \
  BUILD_LIBRARY_FOR_DISTRIBUTION=YES


# Create the XCFramework
${BUILD_CMD} -create-xcframework \
  -framework "./build/${FRAMEWORK_NAME}-iOS.xcarchive/Products/Library/Frameworks/${FRAMEWORK_NAME}.framework" \
  -framework "./build/${FRAMEWORK_NAME}-iOS-Simulator.xcarchive/Products/Library/Frameworks/${FRAMEWORK_NAME}.framework" -output "./build/${FRAMEWORK_NAME}.xcframework"

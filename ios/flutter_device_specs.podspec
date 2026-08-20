#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint flutter_device_specs.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'flutter_device_specs'
  s.version          = '0.1.0'
  s.summary          = 'A Flutter plugin for deep device and hardware specifications.'
  s.description      = <<-DESC
A comprehensive, performance-focused Flutter plugin for retrieving detailed, low-level hardware and system specifications.
                       DESC
  s.homepage         = 'https://github.com/Just2sire/flutter_device_specs'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Just2sire' => 'contact@just2sire.dev' }
  s.source           = { :path => '.' }
  s.source_files = 'flutter_device_specs/Sources/flutter_device_specs/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  # If your plugin requires a privacy manifest, for example if it uses any
  # required reason APIs, update the PrivacyInfo.xcprivacy file to describe your
  # plugin's privacy impact, and then uncomment this line.
  # s.resource_bundles = {'flutter_device_specs_privacy' => ['flutter_device_specs/Sources/flutter_device_specs/PrivacyInfo.xcprivacy']}
end

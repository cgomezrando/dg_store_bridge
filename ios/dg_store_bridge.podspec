Pod::Spec.new do |s|
  s.name             = 'dg_store_bridge'
  s.version          = '1.0.0'
  s.summary          = 'StoreKit 2 AppTransaction / entitlements bridge for Draw & Guess.'
  s.description      = <<-DESC
Exposes StoreKit 2's AppTransaction and Transaction.currentEntitlements to
Flutter over a MethodChannel, so the app can detect buyers who purchased it
before it became free with in-app purchases.
                       DESC
  s.homepage         = 'https://github.com/cgomezrando/dg_store_bridge'
  s.license          = { :type => 'MIT' }
  s.author           = { 'cgomezrando' => 'noreply@example.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform         = :ios, '16.0'
  s.swift_version    = '5.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
end

Pod::Spec.new do |s|
  s.name             = 'hutatsu_ios_hls'
  s.version          = '0.0.1'
  s.summary          = 'Background HLS transfers for Hutatsu'
  s.homepage         = 'https://github.com/Cukurikik/Hutatsu-Application'
  s.license          = { :type => 'GPL-3.0' }
  s.author           = 'Hutatsu contributors'
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*.swift'
  s.dependency 'Flutter'
  s.platform         = :ios, '15.0'
  s.swift_version    = '5.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
end

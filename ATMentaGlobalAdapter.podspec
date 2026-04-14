Pod::Spec.new do |s|
    s.name             = 'ATMentaGlobalAdapter'
    s.version          = '1.1.1'
    s.summary          = 'ATMentaGlobalAdapter.'
    s.description      = 'This is the ATMentaGlobalAdapter. Please proceed to https://www.mentamob.com for more information.'
    s.homepage         = 'https://www.mentamob.com/'
    s.license          = "Custom"
    s.author           = { 'mentasdk' => 'mentasdk.vip@gmail.com' }
    s.source           = { :git => "https://github.com/mentasdk/TopOn-iOS-Pod-Demo.git", :tag => "#{s.version}" }
  
    s.ios.deployment_target = '12.0'
    s.static_framework = true
  
    s.source_files = 'ATMentaGlobalAdapter/**/*'
    s.swift_versions = ['5.0']

    s.dependency 'MentaBaseGlobal', '~> 1.0.26'
    s.dependency 'MentaMediationGlobal', '~> 1.0.26'
    s.dependency 'MentaVlionGlobal', '~> 1.0.26'
    s.dependency 'MentaVlionGlobalAdapter', '~> 1.0.26'
    s.dependency 'TPNiOS'
    s.dependency 'TPNMediationAdxSmartdigimktAdapter'
  
  end

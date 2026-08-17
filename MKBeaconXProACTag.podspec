Pod::Spec.new do |s|
  s.name             = 'MKBeaconXProACTag'
  s.version          = '0.1.1'
  s.summary          = 'A short description of MKBeaconXProACTag.'
  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC
  s.homepage         = 'https://github.com/BeaconX-Pro/iOS-AOA-SDK'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/BeaconX-Pro/iOS-AOA-SDK.git', :tag => s.version.to_s }
  s.ios.deployment_target = '14.0'
  
  # ========== 资源文件 ==========
  s.resource_bundles = {
    'MKBeaconXProACTag' => ['MKBeaconXProACTag/Assets/*.png']
  }
  
  # ========== ConnectManager 层 ==========
  s.subspec 'ConnectManager' do |ss|
    ss.source_files = 'MKBeaconXProACTag/Classes/ConnectManager/**/*.{h,m}'
    ss.dependency 'MKBeaconXProACTag/SDK'
    ss.dependency 'MKBaseModuleLibrary'
  end
  
  # ========== CTMediator 路由层 ==========
  s.subspec 'CTMediator' do |ss|
    ss.source_files = 'MKBeaconXProACTag/Classes/CTMediator/**/*.{h,m}'
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'CTMediator'
  end
  
  # ========== SDK 层（对外提供，客户只需要这个）==========
  s.subspec 'SDK' do |ss|
    ss.source_files = 'MKBeaconXProACTag/Classes/SDK/**/*.{h,m}'
    ss.dependency 'MKBaseBleModule'
  end
  
  # ========== Target 层 ==========
  s.subspec 'Target' do |ss|
    ss.source_files = 'MKBeaconXProACTag/Classes/Target/**/*.{h,m}'
    ss.dependency 'MKBeaconXProACTag/Functions'
  end
  
  # ========== Functions 层（包含所有页面，客户不需要）==========
  s.subspec 'Functions' do |ss|
    ss.source_files = 'MKBeaconXProACTag/Classes/Functions/**/*.{h,m}'
    
    ss.dependency 'MKBeaconXProACTag/SDK'
    ss.dependency 'MKBeaconXProACTag/CTMediator'
    ss.dependency 'MKBeaconXProACTag/ConnectManager'
    
    ss.dependency 'MKBaseModuleLibrary'
    ss.dependency 'MKCustomUIModule'
    ss.dependency 'MKBeaconXCustomUI'
    ss.dependency 'HHTransition'
    ss.dependency 'MLInputDodger'
    ss.dependency 'NordicDFU', '4.16.0'
  end
  
end

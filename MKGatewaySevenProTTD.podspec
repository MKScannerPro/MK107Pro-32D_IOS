#
# Be sure to run `pod lib lint MKGatewaySevenProTTD.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'MKGatewaySevenProTTD'
  s.version          = '1.0.5'
  s.summary          = 'A short description of MKGatewaySevenProTTD.'

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'https://github.com/lovexiaoxia/MKGatewaySevenProTTD'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKGatewaySevenProTTD.git', :tag => s.version.to_s }

  s.ios.deployment_target = '18.0'
  
  s.resource_bundles = {
    'MKGatewaySevenProTTD' => ['MKGatewaySevenProTTD/Assets/*.png']
  }
  
  # 基础依赖
  s.dependency 'MLInputDodger'
  s.dependency 'MKBaseModuleLibrary'
  s.dependency 'MKCustomUIModule'
  s.dependency 'MKScannerCommonModule'

  # ========== Subspec 定义 ==========
  
  s.subspec 'Target' do |target|
    target.source_files = 'MKGatewaySevenProTTD/Classes/Target/**/*.{h,m}'

    target.dependency 'MKGatewaySevenProTTD/Functions'
  end
  
  s.subspec 'CTMediator' do |mediator|
    mediator.source_files = 'MKGatewaySevenProTTD/Classes/CTMediator/**/*.{h,m}'

    mediator.dependency 'CTMediator'
  end
  
  s.subspec 'SDK' do |sdk|
    sdk.source_files = 'MKGatewaySevenProTTD/Classes/SDK/**/*.{h,m}'

    sdk.dependency 'MKBaseBleModule'
    sdk.dependency 'MKBaseMQTTModule'
  end
  
  s.subspec 'DeviceModel' do |device|
    device.source_files = 'MKGatewaySevenProTTD/Classes/DeviceModel/**/*.{h,m}'

    device.dependency 'MKGatewaySevenProTTD/SDK'
  end
  
  s.subspec 'DatabaseManager' do |database|
    database.source_files = 'MKGatewaySevenProTTD/Classes/DatabaseManager/**/*.{h,m}'

    database.dependency 'FMDB'
    
    database.dependency 'MKGatewaySevenProTTD/DeviceModel'
  end
  
  s.subspec 'LoginManager' do |login|
    login.source_files = 'MKGatewaySevenProTTD/Classes/LoginManager/**/*.{h,m}'

    login.dependency 'MKIotCloudManager'
  end
  
  s.subspec 'ScannerModuleManager' do |scannerModule|
    scannerModule.source_files = 'MKGatewaySevenProTTD/Classes/ScannerModuleManager/**/*.{h,m}'
    
    scannerModule.dependency 'MKGatewaySevenProTTD/SDK'
  end
  
  s.subspec 'Functions' do |functions|
    functions.source_files = 'MKGatewaySevenProTTD/Classes/Functions/**/*.{h,m}'
    
    functions.dependency 'MKGatewaySevenProTTD/SDK'
    functions.dependency 'MKGatewaySevenProTTD/DatabaseManager'
    functions.dependency 'MKGatewaySevenProTTD/DeviceModel'
    functions.dependency 'MKGatewaySevenProTTD/CTMediator'
    functions.dependency 'MKGatewaySevenProTTD/LoginManager'
    functions.dependency 'MKGatewaySevenProTTD/ScannerModuleManager'
  end
  
end

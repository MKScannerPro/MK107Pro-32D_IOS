#
# Be sure to run `pod lib lint MKGatewaySevenProTTD.podspec' to ensure this is a
# valid spec before submitting.
#
# Any lines starting with a # are optional, but their use is encouraged
# To learn more about a Podspec see https://guides.cocoapods.org/syntax/podspec.html
#

Pod::Spec.new do |s|
  s.name             = 'MKGatewaySevenProTTD'
  s.version          = '0.1.0'
  s.summary          = 'A short description of MKGatewaySevenProTTD.'

  s.description      = <<-DESC
TODO: Add long description of the pod here.
                       DESC

  s.homepage         = 'https://github.com/lovexiaoxia/MKGatewaySevenProTTD'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'lovexiaoxia' => 'aadyx2007@163.com' }
  s.source           = { :git => 'https://github.com/lovexiaoxia/MKGatewaySevenProTTD.git', :tag => s.version.to_s }

  s.ios.deployment_target = '14.0'
  
  s.resource_bundles = {
    'MKGatewaySevenProTTD' => ['MKGatewaySevenProTTD/Assets/*.png']
  }
  
  # 基础依赖
  s.dependency 'MLInputDodger'
  s.dependency 'MKBaseModuleLibrary'
  s.dependency 'MKCustomUIModule'

  # ========== Subspec 定义 ==========
  
  s.subspec 'Target' do |target|
    target.source_files = 'MKGatewaySevenProTTD/Classes/Target/**/*.{h,m}'
    target.preserve_paths = 'MKGatewaySevenProTTD/Classes/Target/**/*'
    target.dependency 'MKGatewaySevenProTTD/Functions'
  end
  
  s.subspec 'CTMediator' do |mediator|
    mediator.source_files = 'MKGatewaySevenProTTD/Classes/CTMediator/**/*.{h,m}'
    mediator.preserve_paths = 'MKGatewaySevenProTTD/Classes/CTMediator/**/*'
    mediator.dependency 'CTMediator'
  end
  
  s.subspec 'SDK' do |sdk|
    sdk.source_files = 'MKGatewaySevenProTTD/Classes/SDK/**/*.{h,m}'
    sdk.preserve_paths = 'MKGatewaySevenProTTD/Classes/SDK/**/*'
    sdk.dependency 'MKBaseBleModule'
    sdk.dependency 'MKBaseMQTTModule'
  end
  
  s.subspec 'DeviceModel' do |device|
    device.source_files = 'MKGatewaySevenProTTD/Classes/DeviceModel/**/*.{h,m}'
    device.preserve_paths = 'MKGatewaySevenProTTD/Classes/DeviceModel/**/*'
    device.dependency 'MKBaseModuleLibrary'
    device.dependency 'MKGatewaySevenProTTD/SDK'
  end
  
  s.subspec 'DatabaseManager' do |database|
    database.source_files = 'MKGatewaySevenProTTD/Classes/DatabaseManager/**/*.{h,m}'
    database.preserve_paths = 'MKGatewaySevenProTTD/Classes/DatabaseManager/**/*'
    database.dependency 'FMDB'
    database.dependency 'MKGatewaySevenProTTD/SDK'
    database.dependency 'MKGatewaySevenProTTD/DeviceModel'
  end
  
  s.subspec 'LoginManager' do |login|
    login.source_files = 'MKGatewaySevenProTTD/Classes/LoginManager/**/*.{h,m}'
    login.preserve_paths = 'MKGatewaySevenProTTD/Classes/LoginManager/**/*'
    login.dependency 'MKIotCloudManager'
  end
  
  s.subspec 'ScannerModuleManager' do |scannerModule|
    scannerModule.source_files = 'MKGatewaySevenProTTD/Classes/ScannerModuleManager/**/*.{h,m}'
    scannerModule.preserve_paths = 'MKGatewaySevenProTTD/Classes/ScannerModuleManager/**/*'
    scannerModule.dependency 'MKScannerCommonModule'
    scannerModule.dependency 'MKGatewaySevenProTTD/SDK'
  end
  
  s.subspec 'Functions' do |functions|
    functions.source_files = 'MKGatewaySevenProTTD/Classes/Functions/**/*.{h,m}'
    functions.preserve_paths = 'MKGatewaySevenProTTD/Classes/Functions/**/*'
    
    functions.dependency 'MKGatewaySevenProTTD/SDK'
    functions.dependency 'MKGatewaySevenProTTD/DatabaseManager'
    functions.dependency 'MKGatewaySevenProTTD/DeviceModel'
    functions.dependency 'MKGatewaySevenProTTD/CTMediator'
    functions.dependency 'MKGatewaySevenProTTD/LoginManager'
    functions.dependency 'MKGatewaySevenProTTD/ScannerModuleManager'
  end
  
end

import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController
    let authChannel = FlutterMethodChannel(name: "smart_cafe/auth",
                                           binaryMessenger: controller.binaryMessenger)

    authChannel.setMethodCallHandler({
      (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      if call.method == "authenticate" {
        if let args = call.arguments as? [String: Any],
           let reason = args["reason"] as? String {
          print("🔐 Simulating Biometric auth on iOS: \(reason)")
          result(true)
        } else {
          result(FlutterError(code: "BAD_ARGS", message: "Missing reason", details: nil))
        }
      } else {
        result(FlutterMethodNotImplemented)
      }
    })

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}

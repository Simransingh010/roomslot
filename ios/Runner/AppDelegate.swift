import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
    private let channelName = "flutter.dev/NDPSAESLibrary"

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        let controller: FlutterViewController = window?.rootViewController as! FlutterViewController
        let methodChannel = FlutterMethodChannel(name: channelName, binaryMessenger: controller.binaryMessenger)

        methodChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
            if call.method == "NDPSAESInit" {
                guard let args = call.arguments as? [String: Any],
                      let aesMethod = args["AES_Method"] as? String,
                      let text = args["text"] as? String,
                      let encKey = args["encKey"] as? String else {
                    result(FlutterError(code: "INVALID_ARGUMENT", message: "Invalid argument", details: nil))
                    return
                }

                // Perform encryption/decryption and return the result
                let encryptedText = self.performAesOperation(method: aesMethod, text: text, key: encKey)
                result(encryptedText)
            } else {
                result(FlutterMethodNotImplemented)
            }
        }

        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }

    private func performAesOperation(method: String, text: String, key: String) -> String {
        // Implement your AES encryption/decryption logic here
        return "result" // Replace with actual result
    }
}

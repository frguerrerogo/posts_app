import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    let controller = window?.rootViewController as! FlutterViewController
    let messenger = controller.binaryMessenger

    // Register the implementation of Pigeon
    let notificationApi = NotificationApiImpl()
    NotificationApiSetup.setUp(binaryMessenger: messenger, api: notificationApi)

    // Register Flutter plugins
    GeneratedPluginRegistrant.register(with: self)

    // Request notification permissions on startup
    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                DispatchQueue.main.async {
                    UIApplication.shared.registerForRemoteNotifications()
                }
            }
        }
    }

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}


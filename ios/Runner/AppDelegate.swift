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

    // Request notification permissions on startup
    UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
        if granted {
            print("Permisos de notificación concedidos")
        } else if let error = error {
            print("Error solicitando permisos: \(error.localizedDescription)")
        }
    }
    GeneratedPluginRegistrant.register(with: self)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}

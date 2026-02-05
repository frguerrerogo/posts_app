import Foundation
import UserNotifications

class NotificationApiImpl: NotificationApi {

    func showNotification(payload: NotificationPayload) throws {
        let content = UNMutableNotificationContent()
        content.title = payload.title
        content.body = payload.message
        content.sound = .default
        content.badge = NSNumber(value: UIApplication.shared.applicationIconBadgeNumber + 1)

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)
        let request = UNNotificationRequest(
            identifier: payload.id,
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error showing notification: \(error.localizedDescription)")
            }
        }
    }

    func requestNotificationPermissions(completion: @escaping (Result<Bool, Error>) -> Void) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Error requesting permissions: \(error.localizedDescription)")
                completion(.failure(error))
            } else {
                if granted {
                    DispatchQueue.main.async {
                        UIApplication.shared.registerForRemoteNotifications()
                    }
                }
                completion(.success(granted))
            }
        }
    }
}

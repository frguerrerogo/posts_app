import Foundation
import UserNotifications

class NotificationApiImpl: NotificationApi {

    func showNotification(payload: NotificationPayload) throws {
        let content = UNMutableNotificationContent()
        content.title = payload.title
        content.body = payload.message
        content.sound = .default

        // Create an immediate trigger (1 second)
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 1, repeats: false)

        // Create the notification request
        let request = UNNotificationRequest(
            identifier: payload.id,
            content: content,
            trigger: trigger
        )

        // Add the notification
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Error mostrando notificación: \(error.localizedDescription)")
            }
        }
    }

    func requestNotificationPermissions(completion: @escaping (Result<Bool, Error>) -> Void) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                completion(.failure(error))
            } else {
                completion(.success(granted))
            }
        }
    }
}
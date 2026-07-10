//
//  NotificationStatus.swift
//  Skillook
//
//  Created by Rachana's M1 on 27/04/22.
//

import Foundation
import UserNotifications
import UIKit
/*
 Use:- Call This Functions in Viewdidload to check the notification AuthorizationStatus
 NotificationStatus.shared.currentViewController(self)
*/
class NotificationStatus {
    var window: UIWindow?
    private var currentViewController : UIViewController? = nil
    static let shared = NotificationStatus()
    public func currentViewController(_ vc: UIViewController?) {
        self.currentViewController = vc
        NotificationCenter.default.addObserver(self, selector: #selector(checkNotificationsAuthorizationStatus), name: UIApplication.didBecomeActiveNotification, object: nil)
        checkNotificationsAuthorizationStatus()
    }
    @objc private func checkNotificationsAuthorizationStatus() {
        let userNotificationCenter = UNUserNotificationCenter.current()
        userNotificationCenter.getNotificationSettings { (notificationSettings) in
            switch notificationSettings.authorizationStatus {
            case .authorized:
                print("The app is authorized to schedule or receive notifications.")
            case .denied:
                print("The app isn't authorized to schedule or receive notifications.")
                self.notificationPopup()
            case .notDetermined:
                print("The user hasn't yet made a choice about whether the app is allowed to schedule notifications.")
                self.notificationPopup()
            case .provisional:
                print("The application is provisionally authorized to post noninterruptive user notifications.")
                self.notificationPopup()
            case .ephemeral:
                // @available(iOS 14.0, *)
                print("The application is temporarily authorized to post notifications. Only available to app clips.")
            @unknown default:
                print("Unknow Status")
            }
        }
    }
    private func notificationPopup() {
        let alert = UIAlertController(title: "Mention alert title here", message: "Please mention message here", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Settings", style: .default) { _ in
            guard let settingsUrl = URL(string: UIApplication.openSettingsURLString) else {
                return
            }
            if UIApplication.shared.canOpenURL(settingsUrl) {
                UIApplication.shared.open(settingsUrl, completionHandler: { (success) in
                    print(success)
                    // Intentionally unimplemented...
                })
            }
        }
        )
        alert.addAction(UIAlertAction(title: "Cancel", style: .default) { _ in
            // do something for cancel event...
        }
        )
        DispatchQueue.main.async {
            self.currentViewController?.present(alert, animated: true, completion: nil)
        }
    }
}

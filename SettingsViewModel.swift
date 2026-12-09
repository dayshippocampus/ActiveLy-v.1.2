//
//  SettingsView.swift
//  ActiveLy
//
//  Created by iOS-Labor on 29.06.26.
//

import Foundation
import UserNotifications
 
class SettingsViewModel: ObservableObject {
    // MARK: - Notification Management
    
    // Function: Notifikation Request zum ersten Mal sobald Setting Seite geöffnet wird.
    /// Fungsi untuk request izin notifikasi
    func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { success, error in
            if success {
                print("Benachrichtigungserlaubnis wurde erteilt")
            } else if let error = error {
                print("Benachrichtigungserlaubnis wurde verweigert: \(error.localizedDescription)")
            }
        }
    }
    
    // Function: zeit für Notifikation auswählen
    // Fungsi untuk menjadwalkan notifikasi
    func scheduleNotification(reminderTime: Date) {
        let content = UNMutableNotificationContent()
        content.title = "Zeit zum Sport! 🏃‍♂️"
        content.body = "Leg dann deine Aktivitäten in ActiveLy ein."
        content.sound = .default
        
        // Mengatur waktu berdasarkan reminderTime dari View
        let components = Calendar.current.dateComponents([.hour, .minute], from: reminderTime)
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        
        let request = UNNotificationRequest(identifier: "dailyReminder", content: content, trigger: trigger)
        
        // Daftarkan ke sistem iOS
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Planung fehlgeschlagen: \(error.localizedDescription)")
            } else {
                print("Notifikation erfolgreich geplant!")
            }
        }
    }
}

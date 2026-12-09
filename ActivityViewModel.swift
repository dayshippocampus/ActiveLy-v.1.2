//
//  ActivityViewModel.swift
//  ActiveLy
//
//  Created by iOS-Labor on 15.06.26.
//

import Foundation
import SwiftData
// MARK: - ActivityViewModel enthält CRUD Operations für Aktivitäten
// @Observable adalah cara modern Swift (iOS 17+) untuk membuat class yang otomatis memperbarui UI ketika datanya berubah. Pengganti @ObservableObject.
@Observable
class ActivityViewModel {
   // User yang sedang login saat ini
   var currentUser: User?

   // MARK: - Aktivitäten filtern
   /// Fungsi ini menerima SEMUA aktivitas dari database, lalu menyaring mana yang boleh dilihat user yang sedang login.
   func filteredActivities(all activities: [ActivityItem]) -> [ActivityItem] {
       guard let user = currentUser else {
           // Jika belum login, tampilkan kosong
           return []
       }
       // User biasa hanya melihat aktivitasnya sendiri
       // user.id.uuidString dikonversi ke String agar bisa dibandingkan dengan userID
       return activities.filter { $0.userID == user.id.uuidString }
       
   }
    
    /// Khusus untuk menghitung berapa aktivitas di minggu berjalan ini
    func countCurrentWeekActivities(from activities: [ActivityItem]) -> Int {
        let calendar = Calendar.current
        let currentComponents = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: Date())

           return activities.filter { activity in
               let activityComponents = calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: activity.date)
               return activityComponents.yearForWeekOfYear == currentComponents.yearForWeekOfYear &&
                      activityComponents.weekOfYear == currentComponents.weekOfYear
           }.count // Langsung mengembalikan Jumlah Angka (Int)
       }
    


   // MARK: - Aktivität Löschen
   /// Idn: SwiftData membutuhkan modelContext untuk operasi database.Kita hapus item dari context, lalu save.
   /// Der Unterstrich _ist als Wildcard, um beim Aufruf einer Funktion das Explizite Argument-Label zu unterdrücken und den Code dadurch prägnanter sowie lesbarer zu gestalten

    // Diese Funktion löscht permanent ein Aktivität von SwiftData ModelContext. wird von "func deleteActivities" aufgerufen.
   func deleteActivity(_ activity: ActivityItem, context: ModelContext) {
       context.delete(activity)
       do {
           try context.save()
       } catch {
           // Di aplikasi nyata, tampilkan alert ke user
           print("❌ Fehler beim Löschen: \(error.localizedDescription)")
       }
   }

   // MARK: - Adapter für gesture "swipe-to-delete" von Aktivitätenliste in DashboardView (Haupt UI)
   /// IndexSet adalah cara SwiftUI memberitahu "baris mana yang dihapus"
   func deleteActivities(at offsets: IndexSet,
                         from activities: [ActivityItem],
                         context: ModelContext) {

       for index in offsets {
           deleteActivity ( activities[index], context: context)
       }
   }

   // MARK: - Login sederhana (prototype)
   func login(as user: User) {
       currentUser = user
   }

   func logout() {
       currentUser = nil
   }
}

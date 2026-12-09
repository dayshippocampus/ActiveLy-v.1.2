//
//  ActivityItem.swift
//  ActiveLy
//
//  Created by iOS-Labor on 15.06.26.
//

import Foundation
import SwiftData

// MARK: - Properties (ActivityItem Model)
// Menyimpan satu sesi aktivitas olahraga milik seorang user
@Model
class ActivityItem {
   @Attribute(.unique) var id: UUID

   // userID dipakai untuk filter: "tampilkan hanya aktivitas milik user ini"
   var userID: String

   // Nama aktivitas, misalnya "Joggen", "Radfahren"
   var name: String

   // Durasi dalam menit
   var duration: Int

   // Tanggal aktivitas dilakukan
   var date: Date
    
    //username per aktivitas
    var userName: String

    //MARK: - Initializer
    init(userID: String, name: String, duration: Int, date: Date = .now, userName: String) {
       self.id       = UUID()
       self.userID   = userID
       self.name     = name
       self.duration = duration
       self.date     = date
        self.userName = userName
   }

}

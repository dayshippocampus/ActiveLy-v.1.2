//
//  User.swift
//  ActiveLy
//
//  Created by iOS-Labor on 15.06.26.
//

import Foundation
import SwiftData
// MARK: - Role Enum

// Enum ini mendefinisikan dua jenis pengguna:

// - admin: bisa melihat semua data semua user

// - user: hanya bisa melihat datanya sendiri

enum UserRole: String, Codable {
   case admin = "admin"
   case user  = "user"
}

// MARK: - User Model

// @Model memberitahu SwiftData bahwa class ini adalah tabel di database lokal

@Model
class User {

 // @Attribute(.unique) berarti tidak boleh ada dua user dengan id yang sama
   @Attribute(.unique) var id: UUID
   var name: String
    var password: String
    
   // rawValue dipakai agar enum bisa disimpan sebagai String di database
   var roleRaw: String

   // Computed property: mengubah String dari database menjadi enum UserRole
   var role: UserRole {
       get { UserRole(rawValue: roleRaw) ?? .user }
       set { roleRaw = newValue.rawValue }
   }

    init(name: String, password: String, role: UserRole = .user) {
       self.id      = UUID()
       self.name    = name
        self.password = password
       self.roleRaw = role.rawValue

   }

}

//
//  AuthViewModel.swift
//  ActiveLy
//
//  Created by iOS-Labor on 15.06.26.
//

import SwiftUI
// DE: Diese Datei enthält nur die Logik für die Authentifizierung.
// ID: File ini hanya berisi logika untuk proses login/logout.
class AuthViewModel: ObservableObject {
    // MARK: - Published Properties
   @AppStorage("currentUserID") var currentUserID: String = ""
   @Published var isLoggedIn: Bool = false
   @Published var currentUser: User? = nil

    // MARK: - Initializer
   init() {
       isLoggedIn = !currentUserID.isEmpty
   }
    
    // MARK: - Authentication Actions
    ///Session für current Nutzer aktivieren und speichert sein ID
   //menerima user dari database
    func login(user: User) {
        self.currentUserID = user.id.uuidString
       self.currentUser = user
       self.isLoggedIn = true
   }

    ///Session beenden und Login Status löschen
   func logout() {
       self.currentUserID = ""
       self.currentUser = nil
       self.isLoggedIn = false
   }
}


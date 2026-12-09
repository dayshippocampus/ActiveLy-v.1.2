//
//  ActiveLyApp.swift
//  ActiveLy
//
//  Created by iOS-Labor on 08.06.26.
//

import SwiftUI
import SwiftData
// MARK: - App Entry Point
@main
struct ActiveLyApp: App {
    // MARK: - App State and Storage Properties
    @StateObject var authVM = AuthViewModel()
    @AppStorage("isDarkMode") var isDarkMode: Bool = false //deklarasi sensor kiriman dari toggle di Settingsview

    //MARK: - Main Scene
   var body: some Scene {
       WindowGroup {
           if authVM.isLoggedIn {
               DashboardView()
                //modifier.. trus untuk mengaplikasikan darkmode ke seluruh Seite
                   .preferredColorScheme(isDarkMode ? .dark : .light)
           } else {
               LoginView()
           }
       }
       // MARK: - Global Injection and Database Initialization
       //Suntikkan ke seluruh aplikasi
       .environmentObject(authVM) //erlaubt DashBoardView und LoginView access to authVM
       .modelContainer(for: [ActivityItem.self, User.self]) //inisialisasi database untuk seluruh aplikasi. harus tepat diluar Windowgroup
    }
}


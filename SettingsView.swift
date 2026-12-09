//
//  SettingsView.swift
//  ActiveLy
//
//  Created by iOS-Labor on 29.06.26.
//

import SwiftUI

struct SettingsView: View {
    // MARK: - Environment & Storage Properties
    // 1. GUNAKAN ENVIRONMENT OBJECT AGAR TERHUBUNG KE DASHBOARD (Bukan @StateObject)
    @EnvironmentObject var authVM: AuthViewModel

    // 2. SettingsViewModel anrufen. Idn: Panggil SettingsViewModel
    @StateObject var viewModel = SettingsViewModel()

    // 3. Daten Lokal speichern. Idn: Simpan data di memori HP (Double)
    @AppStorage("reminderTimeDouble") var reminderTimeDouble: Double = Date().timeIntervalSince1970
    @AppStorage("isDarkMode") var isDarkMode: Bool = false

    // 4. Konversi Double ke Date untuk DatePicker
    var reminderDate: Binding<Date> {
        Binding(
            get: { Date(timeIntervalSince1970: reminderTimeDouble) },
            set: { reminderTimeDouble = $0.timeIntervalSince1970 }
        )
    }
    
    @AppStorage("weeklyGoal") var weeklyGoal: Int = 5

    // MARK: - Body
    var body: some View {
        Form {
            Section(header: Text("wochentliches Ziel")) {
                // Stepper: tombol + dan - untuk mengubah nilai
                Stepper("Ziel: \(weeklyGoal) Mal", value: $weeklyGoal, in: 1...7)
            }

            
            Section(header: Text("Notifikation")) {
                DatePicker("Uhrzeit: ", selection: reminderDate, displayedComponents: .hourAndMinute)
            }

            Section(header: Text("Aussicht")) {
                Toggle("Dark Mode", isOn: $isDarkMode)
            }

            Section {
                Button(action: saveSettings) {
                    Text("Einstellungen Speichern")
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.blue)
                }
            }

            // MARK: - Log Out Button
            Section {
                Button(action: {
                    authVM.logout() // Ini sekarang akan benar-benar me-logout user!
                }) {
                    Text("Abmelden (Log Out)")
                        .frame(maxWidth: .infinity)
                        .foregroundColor(.red)
                }
            }
        }
        .scrollContentBackground(.hidden) // for the Backgroundgradation
        .activeLyBackground() // ViewExtension
        .navigationTitle("Einstellungen")
        // Minta izin notifikasi otomatis saat halaman Settings dibuka pertama kali
        .onAppear {
            viewModel.requestNotificationPermission()
        }
    }

    // MARK: - Speichern von Notifikation Schedule
    func saveSettings() {
        /// Panggil fungsi penjadwalan dari ViewModel, kirimkan waktunya
        viewModel.scheduleNotification(reminderTime: reminderDate.wrappedValue) // Ambil Date aslinya
    }
}

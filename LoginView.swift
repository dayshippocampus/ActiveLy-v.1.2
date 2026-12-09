//
//  LoginView.swift
//  ActiveLy
//
//  Created by iOS-Labor on 15.06.26.
//

import SwiftUI
import SwiftData // Wichtig: Access to Database
// DE: UI für das Login mit Auto-Registrierung.
// ID: Tampilan login yang otomatis mendaftarkan user jika belum ada.

struct LoginView: View {
    //MARK: - Environment & State Properties
   @EnvironmentObject var authVM: AuthViewModel
   @State private var inputID: String = ""
    @State private var inputPassword: String = ""

    //Lesen von Database
   // Membaca database SwiftData untuk mengecek user yang ada
   @Environment(\.modelContext) private var context
   @Query private var allUsers: [User]

    //MARK: - Body (UI)
   var body: some View {
       VStack(spacing: 20) {
           Text("Willkommen bei ActiveLy")
               .font(.title)
               .bold()
           
           // Bild nehmen von Platzhalter Assets
           Image("ImageIcon")
               .resizable()
               .scaledToFit()
               .frame(width: 120, height: 120)
               .cornerRadius(24)
               .shadow(radius: 5)
               .padding(.bottom, 30)

           TextField("Benutzername (z.B. user1 oder admin)", text: $inputID)
               .textFieldStyle(RoundedBorderTextFieldStyle())
               .autocorrectionDisabled()
               .padding(.horizontal)

           SecureField("Password", text: $inputPassword)
               .textFieldStyle(RoundedBorderTextFieldStyle())
               .padding(.horizontal)

           Button(action: handleLogin) {
               Text("Login")

                   .frame(maxWidth: .infinity)
                   .padding()
                   .background(Color.blue)
                   .foregroundColor(.white)
                   .cornerRadius(10)
           }
           .padding(.horizontal)
       }
   }

   // MARK: - Authentication Logic (Automatic Sign Up & Login)
/// User credential in Swiftdata checken. Falls es neue User ist, dann wird er erneut registriert.
   func handleLogin() {
       // Hapus spasi berlebih
       let cleanInput = inputID.trimmingCharacters(in: .whitespaces)
       guard !cleanInput.isEmpty && !inputPassword.isEmpty else { return }

       // 1. Prüfen, ob User in Database vorhanden und passt zu seinem vorhandenen Password ist
       // Idn: 1. Cek apakah user sudah ada di database dan cocok dengan password yang ada
       if let existingUser = allUsers.first(where: {
           $0.name.lowercased() == cleanInput.lowercased() && $0.password == inputPassword
           }) {

           // Jika ada, langsung login pakai ID-nya
           authVM.login(user: existingUser)

       } else {
           // 2. Erstellen neue User
           //Idn: Jika belum ada, Auto Sign Up
           
           // Prüfen ob "Admin", wer einloggen ist
           //Idn: Cek apakah yang diketik adalah "admin"
           let role: UserRole = (cleanInput.lowercased() == "admin") ? .admin : .user
           let newUser = User(name: cleanInput, password: inputPassword, role: role)
           context.insert(newUser) // Simpan ke SwiftData

           // Langsung login setelah dibuat
           authVM.login(user: newUser)
           print("Neuer Benutzer erstellt und eingeloggt: \(newUser.name) als \(role.rawValue)")

       }

   }

}

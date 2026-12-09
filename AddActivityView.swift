import SwiftUI
import SwiftData

struct AddActivityView: View {
   // MARK: - Environment & ViewModel
   // @Environment(\.modelContext) memberi akses ke database SwiftData
   @Environment(\.modelContext) private var modelContext

   // dismiss dipakai untuk menutup sheet setelah save
   @Environment(\.dismiss) private var dismiss

   // ViewModel dioper dari parent view (agar currentUser tersedia)
   var viewModel: ActivityViewModel

   // MARK: - Form State
   // @State adalah variabel lokal yang ketika berubah, SwiftUI otomatis update tampilan
   @State private var activityName: String = ""
   @State private var duration: Int        = 30     // default 30 menit
   @State private var selectedDate: Date   = .now

   // Untuk menampilkan pesan error
   @State private var showError: Bool    = false
   @State private var errorMessage: String = ""

   // MARK: - Body
   var body: some View {
       NavigationStack {
           Form {
               // Section 1: Informasi Aktivitas
               Section("Art der Aktivität") {
                   TextField("z.B. Rennen, Joggen, Radfahren", text: $activityName)
                       .autocorrectionDisabled()
               }

               // Section 2: Durasi
               Section("Aktivitätsdauer (Minuten)") {
                   // Stepper: tombol + dan - untuk mengubah nilai
                   Stepper("\(duration) min", value: $duration, in: 1...300, step: 5)

                   // Slider sebagai alternatif input durasi (seperti di mockup Pflichtenheft)
                   Slider(value: Binding(
                       get: { Double(duration) },
                       set: { duration = Int($0) }
                   ), in: 1...300, step: 5)
                   .tint(.green)
               }

               // Section 3: Tanggal
               Section("Datum") {
                   DatePicker("Datum wählen",
                              selection: $selectedDate,
                              displayedComponents: .date)
                   .datePickerStyle(.compact)
               }
           }
           .scrollContentBackground(.hidden) // WAJIB ADA INI agar background gradasi kelihatan
           .activeLyBackground() // ViewExtension
           .navigationTitle("Aktivität erfassen")
           .navigationBarTitleDisplayMode(.large)

           // MARK: - Toolbar Buttons
           .toolbar {
               // Tombol batal (kiri)
               ToolbarItem(placement: .cancellationAction) {
                   Button("Abbrechen") {
                       dismiss()
                   }
               }

               // Tombol simpan (kanan)
               ToolbarItem(placement: .confirmationAction) {
                   Button {
                       saveActivity()
                   } label: {
                       Label("Training Speichern", systemImage: "checkmark.circle.fill")
                   }
                   .tint(.green)
                   // Tombol disabled jika nama aktivitas kosong
                   //
                   .disabled(activityName.trimmingCharacters(in: .whitespaces).isEmpty)
               }
           }

           // Alert untuk error
           .alert("Fehler", isPresented: $showError) {
               Button("OK") { }
           } message: {
               Text(errorMessage)
           }
       }
   }

   // MARK: - Save Logic
   private func saveActivity() {
       print("DEBUG: Current User di AddActivityView adalah: \(String(describing: viewModel.currentUser))")
       // Validasi: nama tidak boleh kosong
       let trimmedName = activityName.trimmingCharacters(in: .whitespaces)
       guard !trimmedName.isEmpty else {
           errorMessage = "Bitte geben Sie einen Aktivitätsnamen ein."
           showError    = true
           return
       }

       // Validasi: harus ada user yang login
       guard let user = viewModel.currentUser else {
           errorMessage = "Kein Benutzer angemeldet."
           showError    = true
           return
       }

       // Buat objek baru dan masukkan ke database
       let newActivity = ActivityItem(
           userID:   user.id.uuidString,
           name:     trimmedName,
           duration: duration,
           date:     selectedDate,
           userName: user.name //ambil user dari authVM
       )

       // insert() mendaftarkan objek ke SwiftData context
       modelContext.insert(newActivity)
       do {
           // save() menulis perubahan ke disk (penyimpanan permanen)
           try modelContext.save()
           dismiss() // Tutup sheet setelah berhasil simpan
       } catch {
           errorMessage = "Fehler beim Speichern: \(error.localizedDescription)"
           showError    = true
       }
   }
}

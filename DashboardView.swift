//
//  DashboardView.swift
//  ActiveLy
//
//  Created by iOS-Labor on 15.06.26.
//

import SwiftUI
import SwiftData

struct DashboardView: View {
    // MARK: - Environment & Storage Properties
    @EnvironmentObject var authVM: AuthViewModel
    @Environment(\.modelContext) private var modelContext

    ///Nehmen die Source Datei - alleAktivitäten von database lokale SwiftData aus
    ///idn: Mengambil semua data aktivitas dari database lokal SwiftData.
    @Query(sort: \ActivityItem.date, order: .reverse) private var allActivities: [ActivityItem]
    
    // MARK: - default Wochentliches Ziel
    //Nehmen die wochentliches Ziel von Settings (default 5)
    //Mengambil target mingguan dari Settings (default: 5).
    @AppStorage("weeklyGoal") var weeklyGoal: Int = 5
    //convert weeklyGoal (int) zu Double, um die mathematische Berechnung zu unterstützen.
    //Mengkonversi weeklyGoal (Int) ke Double agar bisa dipakai buat pembagian matematika.
    var weeklyGoalDouble: Double {
        return Double(weeklyGoal)
    }
    
    // MARK: - ViewModel mit Properties anrufen
    @State private var viewModel = ActivityViewModel()
    
    // Datei nehmen 
    // Mengambil data yang sudah difilter oleh ViewModel
    var displayedActivities: [ActivityItem] {
        viewModel.filteredActivities(all: allActivities)
    }
    
    //khusus untuk menghitung progres minggu ini
    var currentWeekCount: Int {
        viewModel.countCurrentWeekActivities(from: displayedActivities)
    }
    
    // MARK: - Body
    var body: some View {
        NavigationStack {
            VStack {
                // MARK: - 1. Wochentliches Progress (Circle Diagramm)
                Section("Wöchentlicher Fortschritt") {
                    ZStack {
                        // Circle Background for the Diagramm (light grey)
                        Circle()
                            .stroke(Color(.systemGray5), lineWidth: 16)
                            .frame(width: 150, height: 150)

                        //  Circle line for the Progress (Blue)
                        Circle()
                            .trim(from: 0.0, to: CGFloat(min(Double(currentWeekCount) / weeklyGoalDouble, 1.0)))
                            .stroke(
                                LinearGradient(colors: [.blue, .cyan], startPoint: .topLeading, endPoint: .bottomTrailing),
                                style: StrokeStyle(lineWidth: 16, lineCap: .round)
                            )
                            .frame(width: 150, height: 150)
                            .rotationEffect(Angle(degrees: -90)) // the rotation of the circle, starting from the top
                            .animation(.spring, value: currentWeekCount)

                        // Nummber in the Middle of the Diagramm as the weekly goal
                        VStack(spacing: 4) {
                            Text("\(currentWeekCount) / \(weeklyGoal)")
                                .font(.title).bold()
                            Text("erledigt")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .center) // allow the circle stay in the middle of the page
                }
                // MARK: - 1a. status erfolgreiches wochentliches Fortschritt
                HStack {
                        Text("\(currentWeekCount) von \(weeklyGoal) erledigt")
                            .font(.subheadline)
                            .foregroundColor(.secondary)

                        Spacer()

                        // status  zeigen, falls wochentliches Ziel erledigt. 
                        if currentWeekCount >= weeklyGoal {
                            Text("🎉 wochentliches Ziel erledigt!")
                                .font(.subheadline)
                                .foregroundColor(.green)
                                .bold()
                        }
                    }
                
                // MARK: - 2. Aktivitätenliste für jeden Nutzer
                // DE: List zeigt die Aktivitäten an und unterstützt das Wischen zum Löschen (swipe-to-delete). Falls eine Aktivitäten vorhanden, zeigt auch Information zur Nutzung (empty State)
                // ID: List menampilkan aktivitas dan mendukung geser untuk menghapus.
                
        if displayedActivities.isEmpty {

                    // MARK: - 2a. Empty State
                    ContentUnavailableView(
                        "Keine Aktivitäten",
                        systemImage: "scribble",
                        description: Text("Trage deine erste Sportaktivität im + ein, um deinen wöchentlichen Fortschritt zu sehen.")
                    )
                    .padding(.vertical, 40)

                } else {

                    // MARK: - 2b. List for the Input von Aktivitäten
                    List {
                        ForEach(displayedActivities) { activity in
                            HStack {
                                // von Links: de Name und Datum
                                VStack(alignment: .leading) {
                                    Text(activity.name)
                                        .font(.headline)

                                    Text(activity.date, style: .date)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }

                                Spacer()

                                // von Rechts: Dauer in Minuten
                                Text("\(activity.duration) Min")
                                    .font(.subheadline)
                                    .bold()
                            }
                        }
                        .onDelete(perform: { offsets in
                            viewModel.deleteActivities(at: offsets, from: displayedActivities, context: modelContext)
                        })
                    }
                    .scrollContentBackground(.hidden) //vor the backgroundgradation
                    .activeLyBackground() //backgroundExtension from ViewExtension
                }
                
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(10)
            .shadow(radius: 2)
            .padding(.horizontal)
            .activeLyBackground() // backgroundExtension from ViewExtension
            
            .navigationTitle("Dashboard")
            .onAppear{
                viewModel.currentUser = authVM.currentUser
            }
            .toolbar {
                // MARK: 3. Toolbars. - 3a. zu AdminView
                ToolbarItem(placement: .topBarTrailing){
                    if viewModel.currentUser?.role == .admin {
                        NavigationLink(destination: AdminView()){
                            Label("Admin", systemImage: "person.badge.shield.checkmark")
                        }
                        
                    }
                }
                
                // MARK: - 3b. Button "+" di Rechts
                ToolbarItem(placement: .topBarTrailing) {
                    NavigationLink(destination: AddActivityView(viewModel: viewModel)) {
                        Image(systemName: "plus")
                    }
                }
                
                // MARK: -  3c&3d"Setting" Button Links (Menschen oben) und "Help" neben Settings
                ToolbarItem(placement: .topBarLeading) {
                    HStack{
                        NavigationLink(destination: SettingsView()) {
                            Image(systemName: "person.circle")
                        }
                        NavigationLink(destination: HelpView()) {
                            Image(systemName: "questionmark.circle")
                        }
                    }
                    
                }// punya ToolbarItem(placement: .topBarLeading)
                
                //tombol LogOut
                //ToolbarItem(placement: .navigationBarLeading){
                  //  Button("Logout"){
                    //    authVM.isLoggedIn = false
                      //  authVM.currentUser = nil
                    //}
                    //.foregroundColor(.red)
                //}
            }// punya .toolbar
        } //punya NavigationStack
        

    }//punya var body: some View
}//punya struct DashboardView: View


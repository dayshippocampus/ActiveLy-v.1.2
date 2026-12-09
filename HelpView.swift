//
//  HelpView.swift
//  ActiveLy
//
//  Created by iOS-Labor on 29.06.26.
//

import SwiftUI

struct HelpView: View {
    // MARK: - Body (UI)
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("So nutzt du ActiveLy..")
                    .font(.largeTitle)
                    .bold()

                SectionView(title: "1. Sporteinträge hinfügen", description: "Tippe auf das '+' Symbol im Dashboard, um eine neue Aktivität hinzuzufügen. Gib den Namen der Aktivität und die Dauer in Minuten")

                SectionView(title: "2. wochentliches Ziel", description: "Du kannst dein wochentliches Ziel im Menü 'Einstellungen' anpassen. Der Fortschrittsbalken im Dashboard aktualisiert sich automatisch")

                SectionView(title: "3. Datenschutz", description: "Deine Aktivitätsdaten werden sicher lokal gespeichert und sind für andere Nutzer nicht sichtbar.")
            }
            .scrollContentBackground(.hidden) // WAJIB ADA INI agar background gradasi kelihatan
            .activeLyBackground() // ViewExtension
            .padding()
        }
        .scrollContentBackground(.hidden) // WAJIB ADA INI agar background gradasi kelihatan
        .activeLyBackground() // ViewExtension
    }
        
}

// Komponen pembantu agar kode rapi
struct SectionView: View {
    let title: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.headline)
                .foregroundColor(.blue)
            Text(description)
                .font(.body)
                .foregroundColor(.secondary)
        }
    }
}

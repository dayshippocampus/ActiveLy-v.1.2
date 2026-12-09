//
//  Untitled.swift
//  ActiveLy
//
//  Created by iOS-Labor on 13.07.26.
//

import SwiftUI

//MARK: - Custom View Extentions
// 1. Buat cetakan background-nya
struct ActiveLyBackgroundModifier: ViewModifier {
    @AppStorage("isDarkMode") var isDarkMode: Bool = false

    func body(content: Content) -> some View {
        ZStack {
            // Background Gradasi
            LinearGradient(
                colors: isDarkMode ? [Color(.systemBackground), Color(.systemGray6)] : [Color.white, Color(.systemBlue).opacity(0.05)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            // Isi Konten Halaman
            content
        }
    }
}

// 2. Bikin shortcut nya agar bisa dipanggil dengan mudah
extension View {
    func activeLyBackground() -> some View {
        self.modifier(ActiveLyBackgroundModifier())
    }
}

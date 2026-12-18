//
//  PraktikaNewsApp.swift
//  MyApp
//
//  Created by Ignas Tautvaišas - HELMES on 15/12/2026.
//

import SwiftUI

@main
struct PraktikaNewsApp: App{
    @State private var favorites = FavoritesStore()
    var body: some Scene {
        WindowGroup{
            MainTabView().environment(favorites)
        }
    }
}

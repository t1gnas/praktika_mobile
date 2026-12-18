//
//  MainTabView.swift
//  MyApp
//
//  Created by Ignas Tautvaišas - HELMES on 15/12/2026.
//

import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView{
            Tab("Feed", systemImage: "newspaper") {
                NavigationStack {
                    NewsListView()
                }
            }
            Tab("Favorites", systemImage: "heart"){
                NavigationStack{
                    FavoritesView()
                }
            }
        }
    }
}

#Preview {
    MainTabView()
        .environment(FavoritesStore())
}

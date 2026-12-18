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
            Tab("Feed", systemImage: "newspaper"){
                NavigationStack{
                    Text("Feed").navigationTitle("Top Stories")
                }
            }
            Tab("Favorites", systemImage: "heart"){
                NavigationStack{
                    Text("Favorites").navigationTitle("Favorite stories")
                }
            }
        }
    }
}

#Preview {
    MainTabView()
}

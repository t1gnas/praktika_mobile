//
//  FavoritesView.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 18/12/2026.
//

import SwiftUI

struct FavoritesView: View {
    @Environment(FavoritesStore.self) private var favorites
    
    var body: some View{
        Group{
            if favorites.articles.isEmpty {
                ContentUnavailableView(
                    "No favorites yet",
                    systemImage: "heart",
                    description: Text("Tap the heart on an article to save it here.")
                )
            } else {
                List(favorites.articles) {
                    article in NavigationLink(value: article){
                        ArticleRow(article: article)
                    }
                }.listStyle(.plain)
            }
        }
        .navigationTitle("Favorites")
        .navigationDestination(for: Article.self) {article in ArticleDetailView(article: article)
        }
    }
}

#Preview("Empty") {
    NavigationStack { FavoritesView() }
        .environment(FavoritesStore())
}

#Preview("With favorites") {
    let store = FavoritesStore(defaults: UserDefaults(suiteName: UUID().uuidString)!)
    store.toggle(.sample)
    return NavigationStack { FavoritesView() }
        .environment(store)
}

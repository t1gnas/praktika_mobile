//
//  FavoriteButton.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 18/12/2026.
//

import SwiftUI

struct FavoriteButton: View {
    let article: Article
    @Environment(FavoritesStore.self) private var favorites
    
    var body: some View{
        let isFavorite = favorites.isFavorite(article)
        
        Button {
            favorites.toggle(article)
        } label: {
            Image(systemName: isFavorite ? "heart.fill" : "heart").foregroundStyle(isFavorite ? Color.blue : Color.secondary)
        }.buttonStyle(.borderless)
    }
}


#Preview {
    FavoriteButton(article: .sample)
        .environment(FavoritesStore())
}

//
//  FavoritesStore.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 18/12/2026.
//

import Foundation

@MainActor
@Observable

final class FavoritesStore{
    private(set) var articles: [Article] = []
    
    private let defaults: UserDefaults
    private let key = "favoriteArticles"
    
    init(defaults: UserDefaults = .standard){
        self.defaults = defaults
        load()
    }
    func isFavorite(_ article: Article) -> Bool{
        articles.contains{$0.id == article.id}
    }
    
    func toggle(_ article: Article){
        if let index = articles.firstIndex(where: {$0.id == article.id}){
            articles.remove(at: index)
        } else {
            articles.insert(article, at: 0)
        }
    }
    
    private func save(){
        do {
            let data = try JSONEncoder().encode(articles)
            defaults.set(data, forKey: key)
        } catch {
            print("Failed to save favorites", error)
        }
    }
    
    private func load(){
        guard let data = defaults.data(forKey: key) else {return}
        do{
            articles = try JSONDecoder().decode([Article].self, from: data)
        } catch {
            print ("Failed to load favorites:", error)
        }
    }
}

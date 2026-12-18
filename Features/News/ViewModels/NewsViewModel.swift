//
//  NewsViewModel.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 16/12/2026.
//

import Foundation

@MainActor
@Observable
final class NewsViewModel{
    enum LoadState{
        case loading
        case loaded([Article])
        case empty
        case failed(String)
    }
    
    struct Query: Equatable{
        var category: NewsCategory
        var text: String
    }
    var state: LoadState = .loading
    var selectedCategory: NewsCategory = .general
    var searchText = ""
    
    var isSearching: Bool {!trimmedSearchText.isEmpty}
    var query: Query {Query(category: selectedCategory, text: trimmedSearchText)}
    
    private var trimmedSearchText:String{
        searchText.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private let service: NewsService
    init(service: NewsService = NewsAPIService()){
        self.service = service
    }
    func load() async{
        if isSearching{
            try? await Task.sleep(for: .milliseconds(500))
            if Task.isCancelled{return}
        }
        state = .loading
        do{
            let articles: [Article]
            if isSearching{
                articles = try await service.search(query: trimmedSearchText)
            } else{
                articles = try await service.topHeadlines(category: selectedCategory)
            }
            state = articles.isEmpty ? .empty : .loaded(articles)
        } catch {
            if Task.isCancelled {return}
            state = .failed(error.localizedDescription)
        }
    }
}

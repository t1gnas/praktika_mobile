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
    var state: LoadState = .loading

    private let service: NewsService
    init(service: NewsService = NewsAPIService()){
        self.service = service
    }
    func load() async{
        do{
            let articles = try await service.topHeadlines(category: .general)
            state = articles.isEmpty ? .empty : .loaded(articles)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}

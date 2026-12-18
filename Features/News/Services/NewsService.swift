//
//  NewsService.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 15/12/2026.
//

import Foundation

protocol NewsService{
    func topHeadlines(category:NewsCategory) async throws -> [Article]
    func search(query:String) async throws -> [Article]
}

struct NewsAPIService: NewsService{
    func topHeadlines(category: NewsCategory) async throws -> [Article] {
        try await fetch("top-headlines", [
            "country": APIConfig.country,
            "category": category.rawValue,
            "pageSize": "\(APIConfig.pageSize)"
        ])
    }
    func search(query: String) async throws -> [Article]{
        try await fetch ("everything", [
            "q": query,
            "language": "en",
            "sortBy": "publishedAt",
            "pageSize": "\(APIConfig.pageSize)"
        ]
        )
    }
    private func fetch(_ endpoint: String, _ params: [String:String]) async throws -> [Article]{
        let url = APIConfig.baseURL.appending(path: endpoint).appending(queryItems: params.map {URLQueryItem(name: $0.key, value: $0.value)})
        var request = URLRequest(url:url)
        request.setValue(APIConfig.apiKey, forHTTPHeaderField: "X-Api-Key")
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        guard let data = try? await URLSession.shared.data(for:request).0 else {throw NewsError.network}
        guard let response = try? decoder.decode(NewsApiResponse.self, from: data) else {throw NewsError.decoding}
        guard response.status == "ok" else {throw NewsError.server(response.message ?? "Unknown error")}
        return (response.articles ?? []).compactMap(Article.init(apiArticle:))
    }
}

private extension Article{
    init?(apiArticle a: NewsAPIArticle){
        guard a.title != "[Removed]", let url = URL(string: a.url) else {return nil}
        
        self.init(
            title: a.title,
            sourceName: a.source.name,
            author: a.author,
            summary: a.description,
            content: a.content,
            url: url,
            imageURL: a.urlToImage.flatMap(URL.init(string:)),
            publishedAt: a.publishedAt
        )
    }
}


struct MockNewsService: NewsService {
    var result: Result<[Article], NewsError> = .success([.sample, .sample, .sample])
    var delay: Duration = .zero
    
    func topHeadlines(category: NewsCategory) async throws -> [Article] {
        try await Task.sleep(for: delay)
        return try result.get()
    }

    func search(query: String) async throws -> [Article] {
        try await Task.sleep(for: delay)
        return try result.get()
    }
}

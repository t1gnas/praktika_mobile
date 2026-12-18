//
//  NewsApiModels.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 15/12/2026.
//

import Foundation

struct NewsApiResponse: Decodable {
    let status: String
    let totalResults: Int?
    let articles: [NewsAPIArticle]?
    let code: String?
    let message: String?
}

struct NewsAPIArticle: Decodable{
    struct Source: Decodable {let name: String}
    
    let source: Source
    let author: String?
    let title: String
    let description: String?
    let url: String
    let urlToImage: String?
    let publishedAt: Date
    let content: String?
}

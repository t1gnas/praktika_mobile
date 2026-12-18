//
//  Article.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 15/12/2026.
//

import Foundation

struct Article: Identifiable, Hashable, Codable{
    let title: String
    let sourceName: String
    let author: String?
    let summary: String?
    let content: String?
    let url: URL
    let imageURL: URL?
    let publishedAt: Date
    var id: URL {url}
}

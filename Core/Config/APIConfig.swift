//
//  APIConfig.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 15/12/2026.
//

import Foundation

enum APIConfig {
    static let baseURL = URL(string: "https://newsapi.org/v2")!
    static let apiKey = Secrets.newsAPIKey
    static let country = "us"
    static let pageSize = 30
}

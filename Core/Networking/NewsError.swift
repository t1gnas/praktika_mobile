//
//  NewsError.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 15/12/2026.
//

import Foundation

enum NewsError: LocalizedError {
    case network            // no internet, timeout
    case server(String)     // NewsAPI said no (bad key, rate limit...)
    case decoding           // the response didn't match what we expected

    var errorDescription: String? {
        switch self {
        case .network:  "Couldn't connect. Check your internet connection and try again."
        case .server(let message): "The news service returned an error: \(message)"
        case .decoding: "Something went wrong reading the news. Please try again."
        }
    }
}

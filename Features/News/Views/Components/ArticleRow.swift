//
//  ArticleRow.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 16/12/2026.
//

import SwiftUI

struct ArticleRow: View{
    let article: Article
    
    var body: some View{
        HStack(alignment: .top, spacing: 12){
            AsyncImage(url: article.imageURL){
                image in image.resizable().scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.2)
            }
            .frame(width:80, height: 80)
            .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 4){
                Text(article.title).font(.headline).lineLimit(2)
                Text(article.author ?? article.sourceName).font(.headline).lineLimit(2)
                if let summary = article.summary{
                    Text(summary).font(.caption).lineLimit(2)
                }
                Text(article.publishedAt.formatted(.relative(presentation: .named))).font(.caption2).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
            FavoriteButton(article: article)
        }
    }
}

#Preview {
    ArticleRow(article: .sample)
        .padding()
        .environment(FavoritesStore())
}

extension Article {
    static let sample = Article(
        title: "Scientists discover a new species of deep-sea octopus",
        sourceName: "BBC News",
        author: "Jane Doe",
        summary: "The creature was found at a depth of 4,000 metres off the coast of Chile.",
        content: nil,
        url: URL(string: "https://example.com/octopus")!,
        imageURL: URL(string: "https://picsum.photos/400"),
        publishedAt: .now.addingTimeInterval(-3600)
    )
}

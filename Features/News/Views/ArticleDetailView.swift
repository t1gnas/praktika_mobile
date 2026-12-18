//
//  ArticleDetailView.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 18/12/2026.
//

import SwiftUI

struct ArticleDetailView:View {
    let article: Article
    
    var body: some View{
        ScrollView{
            VStack(alignment: .leading, spacing:16){
                if let imageURL = article.imageURL{
                    Color.gray.opacity(0.2).frame(height:250).overlay{
                        AsyncImage(url:imageURL){image in image.resizable().scaledToFill()
                        } placeholder: {
                            ProgressView()
                        }
                    }.clipped()
                }
                
                VStack(alignment: .leading, spacing: 12){
                    Text(article.title).font(.title2.bold())
                    Text(byline).font(.subheadline).foregroundStyle(.secondary)
                    Text(article.publishedAt.formatted(date: .long, time: .shortened)).font(.caption).foregroundStyle(.secondary)
                    if let summary = article.summary{
                        Text(summary)
                    }
                    Link(destination: article.url){Label("Read full article", systemImage: "safari")}.buttonStyle(.borderedProminent).padding(.top, 8)
                }.padding(.horizontal)
            }
        }.navigationBarTitleDisplayMode(.inline)
    }
    private var byline: String{
        if let author = article.author, !author.isEmpty{
            return "By \(author) - \(article.sourceName)"
        }
        return article.sourceName
    }
}

#Preview {
    NavigationStack {
        ArticleDetailView(article: .sample)
        .environment(FavoritesStore())
    }
}

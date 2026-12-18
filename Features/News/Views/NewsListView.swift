//
//  NewsListView.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 16/12/2026.
//

import SwiftUI

struct NewsListView: View{
    @State private var viewModel: NewsViewModel
    init(service: NewsService=NewsAPIService()){
        _viewModel = State(initialValue: NewsViewModel(service: service))
    }
    var body: some View{
        VStack(spacing: 0){
            if !viewModel.isSearching
            {
                CategoryPicker(selection: $viewModel.selectedCategory)
            }
            content.frame(maxHeight: .infinity)
        }.navigationTitle("Top Stories").searchable(text: $viewModel.searchText, placement: .navigationBarDrawer(displayMode: .always), prompt: "Search news").task(id: viewModel.query){
            await viewModel.load()
        }
        .navigationDestination(for: Article.self) {article in ArticleDetailView(article: article)}
    }
    
    @ViewBuilder
    private var content: some View{
        switch viewModel.state{
        case .loading:
            ProgressView("Loading news...")
        case .loaded(let articles):
            List(articles){article in NavigationLink(value: article){ArticleRow(article: article)}}.listStyle(.plain)
        case .empty:
            if viewModel.isSearching{
                ContentUnavailableView.search(text: viewModel.searchText)
            } else {
                ContentUnavailableView("No articles",
                                       systemImage: "newspaper",
                                       description: Text("There's nothing here right now. Try again later"))}
        case .failed(let message):
            ContentUnavailableView{
                Label("Couldn't load news", systemImage: "wifi.exclamationmark")
            } description: {
                Text(message)
            } actions: {
                Button("Try again"){
                    Task {
                        await viewModel.load()
                    }
                }.buttonStyle(.borderedProminent)
            }
        }
    }
}

#Preview("Loaded") {
    NavigationStack { NewsListView(service: MockNewsService()) }
        .environment(FavoritesStore())
}

#Preview("Loading") {
    NavigationStack { NewsListView(service: MockNewsService(delay: .seconds(1000))) }
}

#Preview("Empty") {
    NavigationStack { NewsListView(service: MockNewsService(result: .success([]))) }
}

#Preview("Error") {
    NavigationStack { NewsListView(service: MockNewsService(result: .failure(.network))) }
}


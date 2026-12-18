//
//  CategoryPicker.swift
//  praktika_mobile
//
//  Created by Ignas Tautvaišas - HELMES on 18/12/2026.
//

import SwiftUI

struct CategoryPicker: View {
    @Binding var selection: NewsCategory
    
    var body: some View{
        ScrollView(.horizontal, showsIndicators: false){
            HStack(spacing: 8){
                ForEach(NewsCategory.allCases){category in Button(category.title){
                    selection = category
                }.buttonStyle(.bordered).tint(category == selection ? .accentColor : .secondary)
                }
            }.padding(.horizontal).padding(.vertical, 8)
        }
    }
}

#Preview {
    @Previewable @State var category: NewsCategory = .general
    CategoryPicker(selection: $category)
}

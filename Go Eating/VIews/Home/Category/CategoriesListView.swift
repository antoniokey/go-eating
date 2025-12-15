//
//  CategoriesListView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 7.06.23.
//

import SwiftUI

struct CategoriesListView: View {
    @Binding var selectedCategory: String
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(RestaurantType.allCases, id: \.id) { restaurantType in
                    CategoryView(
                        selectedCategory: $selectedCategory,
                        restaurantType: restaurantType.rawValue
                    )
                }
            }
        }
            .frame(width: UIScreen.main.bounds.width)
    }
}

struct CategoriesListView_Previews: PreviewProvider {
    @State static var selectedCategory: String = ""

    static var previews: some View {
        CategoriesListView(selectedCategory: $selectedCategory)
    }
}

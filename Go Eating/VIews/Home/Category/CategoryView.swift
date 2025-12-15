//
//  CategoryView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 7.06.23.
//

import SwiftUI

struct CategoryView: View {
    @Binding var selectedCategory: String
    
    var restaurantType: String
    
    var body: some View {
        Button {
            selectedCategory = restaurantType
        } label: {
            VStack {
                Image("\(restaurantType)")
                    .resizable()
                    .frame(width: 100, height: 80)
                    .scaledToFit()
                    .clipShape(Circle())
                
                Text(restaurantType)
                    .font(.title2)
                    .foregroundColor(.gray)
            }
        }
    }
}

struct CategoryView_Previews: PreviewProvider {
    @State static var selectedCategory: String = ""

    static var previews: some View {
        CategoryView(
            selectedCategory: $selectedCategory,
            restaurantType: RestaurantType.Sushi.rawValue
        )
    }
}

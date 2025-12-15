//
//  RestaurantView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 7.06.23.
//

import SwiftUI

struct RestaurantsListView: View {
    @EnvironmentObject var restaurantModelData: RestaurantModelData
    
    @Binding var searchValue: String
    @Binding var selectedCategory: String
    
    var filteredRetaurants: [Restaurant] {
        let filteredByCategory = selectedCategory.isEmpty
            ? restaurantModelData.restaurants
            : restaurantModelData.restaurants.filter {
                $0.type.lowercased() == selectedCategory.lowercased()
            }
        
        let filteredBySearch = searchValue.isEmpty
            ? filteredByCategory
            : filteredByCategory.filter {
                $0.name.lowercased().contains(searchValue.lowercased())
            }
        
        return filteredBySearch
    }
    
    var body: some View {
        ForEach(filteredRetaurants) { restaurant in
            NavigationLink {
                RestaurantDetailsView(restaurant: restaurant)
            } label: {
                RestaurantView(restaurant: restaurant)
            }
        }
            .environmentObject(restaurantModelData)
    }
}

struct RestaurantsListView_Previews: PreviewProvider {
    @State static var searchValue: String = ""
    @State static var selectedCategory: String = ""
    
    static var previews: some View {
        RestaurantsListView(
            searchValue: $searchValue,
            selectedCategory: $selectedCategory
        )
            .environmentObject(RestaurantModelData())
    }
}

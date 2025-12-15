//
//  RestaurantView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 7.06.23.
//

import SwiftUI

struct RestaurantView: View {
    var restaurant: Restaurant
    
    var body: some View {
        VStack(alignment: .leading) {
            Image(restaurant.image)
                .resizable()
                .frame(width: UIScreen.main.bounds.width, height: 300)
            
            VStack(alignment: .leading) {
                Text(restaurant.name)
                    .font(.title)
                
                Label("4.9 Great", systemImage: "star.fill")
                    .font(.title3)
            }
            .foregroundColor(.primary)
            .padding(.leading, 10)
        }
        .padding(.bottom, 20)
    }
}

struct RestaurantView_Previews: PreviewProvider {
    static var previews: some View {
        RestaurantView(restaurant: RestaurantModelData().restaurants[0])
    }
}

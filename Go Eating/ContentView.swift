//
//  ContentView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 6.06.23.
//

import SwiftUI

struct ContentView: View {
    @StateObject var restaurantModelData = RestaurantModelData()
    @StateObject var appModelData = AppModelData()
    
    var body: some View {
        VStack {
            NavigationView {
                TabView(selection: $appModelData.selectedTabItem) {
                    HomeView()
                        .tabItem {
                            Label("Home", systemImage: "house")
                        }
                        .tag(TabItem.Home)
                    
                    
                    CartView()
                        .tabItem {
                            Label("Cart", systemImage: "cart")
                        }
                        .badge(restaurantModelData.cartItems.count)
                        .tag(TabItem.Cart)
                }
            }
        }
            .environmentObject(restaurantModelData)
            .environmentObject(appModelData)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(RestaurantModelData())
            .environmentObject(AppModelData())
    }
}

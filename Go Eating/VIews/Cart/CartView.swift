//
//  CartView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 8.06.23.
//

import SwiftUI

struct CartView: View {
    @EnvironmentObject var restaurantModelData: RestaurantModelData
    
    @State var isCartItemDeleteBottomSheetOpened = false
    
    var body: some View {
        if restaurantModelData.cartItems.count == 0 {
            EmptyCartView()
        } else {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    ForEach(restaurantModelData.cartItems, id: \.id) { cartItem in
                        CartItemView(
                            isCartItemDeleteBottomSheetOpened: $isCartItemDeleteBottomSheetOpened,
                            cartItem: cartItem
                        )
                            .sheet(isPresented: $isCartItemDeleteBottomSheetOpened) {
                                CartItemDeleteConfirmationView(
                                    isCartItemDeleteBottomSheetOpened: $isCartItemDeleteBottomSheetOpened,
                                    cartItem: cartItem
                                )
                                    .presentationDetents([.fraction(0.20)])
                            }
                    }
                }
            }
                .padding(.bottom, 10)
        }
    }
}

struct CartView_Previews: PreviewProvider {
    static var previews: some View {
        CartView()
            .environmentObject(RestaurantModelData())
    }
}

//
//  CartItemDeleteConfirmationView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 13.06.23.
//

import SwiftUI

struct CartItemDeleteConfirmationView: View {
    @EnvironmentObject var restaurantModelData: RestaurantModelData

    @Binding var isCartItemDeleteBottomSheetOpened: Bool
    
    var cartItem: MenuItem
    
    var body: some View {
        ZStack {
            Color(.lightGray)
            
            VStack {
                Text("Are you sure you want to remove the item from the cart?")
                    .font(.title2)
                    .fontWeight(.bold)
                
                HStack(spacing: 20) {
                    Button {
                        isCartItemDeleteBottomSheetOpened.toggle()
                    } label: {
                        ZStack {
                            Color(.red)
                                .cornerRadius(20)
                            
                            Text("No")
                        }
                    }
                    
                    Button {
                        restaurantModelData.cartItems.removeAll { $0.id == cartItem.id }
                        isCartItemDeleteBottomSheetOpened.toggle()
                    } label: {
                        ZStack {
                            Color(.green)
                                .cornerRadius(20)
                            
                            Text("Yes")
                        }
                    }
                }
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(.horizontal, 10)
                    .frame(height: 50)
            }
                .padding(.horizontal, 20)
                .padding(.bottom, 25)
        }
            .ignoresSafeArea()
    }
}

struct CartItemDeleteConfirmationView_Previews: PreviewProvider {
    static var restaurantModelData = RestaurantModelData()
    
    @State static var isCartItemDeleteBottomSheetOpened = false

    static var previews: some View {
        CartItemDeleteConfirmationView(
            isCartItemDeleteBottomSheetOpened: $isCartItemDeleteBottomSheetOpened,
            cartItem: restaurantModelData.menuItems[0]
        )
            .environmentObject(restaurantModelData)
    }
}

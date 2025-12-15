//
//  CartItemView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 13.06.23.
//

import SwiftUI

struct CartItemView: View {
    @EnvironmentObject var restaurantModelData: RestaurantModelData
    
    @Binding var isCartItemDeleteBottomSheetOpened: Bool

    var cartItem: MenuItem
    
    var body: some View {
        ZStack {
            Color(.lightGray)
                .cornerRadius(20)
            
            HStack(alignment: .top) {
                Image(cartItem.image)
                    .resizable()
                    .frame(width: 100)
                    .cornerRadius(20)
                
                VStack(alignment: .leading) {
                    Text(cartItem.name)
                        .font(.title)
                    
                    Text("$\(String(format: "%.2f", cartItem.price))")
                        .font(.title2)
                        .fontWeight(.bold)
                }
                    .padding(.leading, 10)
                    .padding(.bottom, 5)
                    .foregroundColor(.white)
                
                Spacer()
                
                Button {
                    isCartItemDeleteBottomSheetOpened.toggle()
                } label: {
                    Image(systemName: "trash")
                        .foregroundColor(.red)
                }
            }
                .padding(10)
        }
            .padding(.horizontal, 10)
            .frame(height: 150)
    }
}

struct CartItemView_Previews: PreviewProvider {
    static var restaurantModelData = RestaurantModelData()
    
    @State static var isCartItemDeleteBottomSheetOpened = false
    
    static var previews: some View {
        CartItemView(
            isCartItemDeleteBottomSheetOpened: $isCartItemDeleteBottomSheetOpened,
            cartItem: restaurantModelData.menuItems[0]
        )
            .environmentObject(restaurantModelData)
    }
}

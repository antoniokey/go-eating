//
//  RestaurantMenuItemCheckoutView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 12.06.23.
//

import SwiftUI

struct RestaurantMenuItemCheckoutView: View {
    @EnvironmentObject var restaurantModelData: RestaurantModelData

    @Binding var isBottomSheetOpened: Bool
    @Binding var menuItem: MenuItem?

    @State var menuItemCount = 1

    var itemsCount = 5
    
    var body: some View {
        VStack {
            VStack(alignment: .leading, spacing: 20) {
                Image(menuItem?.image ?? "")
                    .resizable()
                    .frame(height: 300)
     
                Text(menuItem?.description ?? "")
                    .padding(.horizontal)
            }
                .ignoresSafeArea()

            Spacer()
            
            ZStack {
                Color(.gray)
                
                VStack {
                    HStack {
                        Text(menuItem?.name ?? "")
                        
                        Spacer()
                        
                        Text("$\(String(format: "%.2f", menuItem?.price ?? 0))")
                    }
                        .font(.title2)
                    
                    HStack {
                        CounterView(counter: $menuItemCount, itemsCount: itemsCount)
                        
                        Button {
                            restaurantModelData.cartItems.append(menuItem!)
                            isBottomSheetOpened.toggle()
                        } label: {
                            ZStack {
                                Color(.yellow)
                                
                                Text("Add")
                                    .font(.title2)
                                    .foregroundColor(.black)
                                    .fontWeight(.bold)
                            }
                            .frame(height: 60)
                            .cornerRadius(20)
                        }
                    }
                        .padding(.top, 10)
                }
                    .padding(.horizontal)
            }
                .ignoresSafeArea()
                .frame(height: 150)
        }
    }
}

struct RestaurantMenuItemCheckoutView_Previews: PreviewProvider {
    static var restaurantModelData = RestaurantModelData()
    
    @State static var isBottomSheetOpened = false
    @State static var menuItem: MenuItem? = restaurantModelData.menuItems[0]
    
    static var previews: some View {
        RestaurantMenuItemCheckoutView(isBottomSheetOpened: $isBottomSheetOpened, menuItem: $menuItem)
            .environmentObject(restaurantModelData)
    }
}

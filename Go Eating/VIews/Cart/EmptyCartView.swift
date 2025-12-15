//
//  SwiftUIView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 13.06.23.
//

import SwiftUI

struct EmptyCartView: View {
    @EnvironmentObject var appModelData: AppModelData

    var body: some View {
        NavigationView {
            VStack {
                Text("No items in the cart!")
                    .font(.title2)
                
                Button {
                    appModelData.selectedTabItem = TabItem.Home
                } label: {
                    Capsule()
                        .frame(height: 40)
                        .overlay {
                            Text("Open Menu")
                                .foregroundColor(.white)
                                .font(.title2)
                        }
                        .padding(.horizontal, 50)
                        .foregroundColor(.gray)
                }
            }
            .frame(height: 100)
        }
    }
}

struct EmptyCartView_Previews: PreviewProvider {
    static var previews: some View {
        EmptyCartView()
            .environmentObject(AppModelData())
    }
}

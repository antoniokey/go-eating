//
//  SideMenuItemView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 8.06.23.
//

import SwiftUI

struct SideMenuItemView: View {
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "person")
                .font(.title2)
                .frame(width: 24, height: 24)
            
            Text("Person")
                .font(.title2)
            
            Spacer()
        }
        .padding(.leading, 20)
        .padding(.top, 10)
    }
}

struct SideMenuItemView_Previews: PreviewProvider {
    static var previews: some View {
        SideMenuItemView()
    }
}

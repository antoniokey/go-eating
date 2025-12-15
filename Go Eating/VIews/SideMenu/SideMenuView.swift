//
//  SideMenu.swift
//  Go Eating
//
//  Created by Anton Kalkou on 8.06.23.
//

import SwiftUI

struct SideMenuView: View {
    var body: some View {
        VStack(alignment: .leading) {
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 64, height: 64)
                .clipShape(Circle())
                .padding(.leading, 20)
                .padding(.bottom, 20)
            
            ForEach(0..<5) { _ in
                NavigationLink {
                    Text("Side menu navigation screen")
                } label: {
                    SideMenuItemView()
                }
            }
            
            Spacer()
        }
    }
}

struct SideMenu_Previews: PreviewProvider {
    static var previews: some View {
        SideMenuView()
    }
}

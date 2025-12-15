//
//  SearchView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 7.06.23.
//

import SwiftUI

struct SearchView: View {
    @Binding var searchValue: String

    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
            
            TextField("Search restaurants", text: $searchValue)
                .font(.title3)
                .autocapitalization(.none)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 15)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(Color(.systemGray5))
        )
    }
}

struct SearchView_Previews: PreviewProvider {
    @State static var searchValue = ""
    
    static var previews: some View {
        SearchView(searchValue: $searchValue)
    }
}

//
//  SplashCreenView.swift
//  Go Eating
//
//  Created by Anton Kalkou on 15.06.23.
//

import SwiftUI

struct SplashScreenView: View {
    @State var isMainContentAvtive = false
    @State var scaleSize = 0.8
    @State var opacity = 0.7
    
    var body: some View {
        if isMainContentAvtive {
            ContentView()
        } else {
            VStack {
                Text("Go Eating")
                    .font(.system(size: 80))
                    .scaleEffect(scaleSize)
                    .opacity(opacity)
                    .onAppear {
                        withAnimation(.easeIn(duration: 1.5)) {
                            opacity = 1.0
                            scaleSize = 1.0
                        }
                    }
            }
                .onAppear {
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.7) {
                        withAnimation {
                            isMainContentAvtive = true
                        }
                    }
                }
        }
    }
}

struct SplashCreenView_Previews: PreviewProvider {
    static var previews: some View {
        SplashScreenView()
    }
}

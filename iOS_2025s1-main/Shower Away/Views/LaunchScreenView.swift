//
//  LaunchScreenView.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//

import SwiftUI

struct LaunchScreenView: View {
    @State private var showMainView = false  // To trigger transition

    var body: some View {
        VStack {
            Image("SplashScreen")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }

        .ignoresSafeArea()
        .onAppear {
            startCountdown()  // Start the countdown on appear
        }
        .fullScreenCover(isPresented: $showMainView) {
            MainView()  // Show the MainView after the countdown
        }
    }

    // Countdown function
    private func startCountdown() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            showMainView = true  // Trigger the transition after 1 second
        }
    }
}


#Preview {
    LaunchScreenView()
}

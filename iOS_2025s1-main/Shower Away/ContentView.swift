//
//  ContentView.swift
//  Shower Away
//
//  Created by 李靖 on 6/8/2024.


import SwiftUI

struct ContentView: View {
    @State private var selectedTab: Int = 1
    @Binding var appState: AppState
    @Binding var hasUserLoggedOut: Bool
    @StateObject private var viewModel = BookingListViewModel()

    var body: some View {
        TabView(selection: $selectedTab) {

            // Main Map Screen
            MapScreen()
                .tabItem {
                    Image(systemName: "magnifyingglass")
                    Text("Find")
                }
                .tag(1)

            // Booking List View
            BookingListView(viewModel: viewModel)
                .tabItem {
                    Image(systemName: "bell.fill")
                    Text("Bookings")
                }
                .tag(2)

            // News Page View (New Tab)
            NewsPageContainerView()
                .tabItem {
                    Image(systemName: "book.pages")
                    Text("News")
                }
                .tag(3)
            
            // More Screen
            MorePageView(appState: $appState, hasUserLoggedOut: $hasUserLoggedOut)
                .tabItem {
                    Image(systemName: "ellipsis")
                    Text("More")
                }
                .tag(4)
        }
        .accentColor(Color(red: 0.639, green: 0.561, blue: 0.219)) // Set the accent color for selected tabs
        .onAppear {
            self.selectedTab = 1
        }
    }
}

#Preview {
    ContentView(appState: .constant(AppState.authenticated), hasUserLoggedOut: .constant(false))
}

#Preview("Dark Mode") {
    ContentView(appState: .constant(AppState.authenticated), hasUserLoggedOut: .constant(false))
        .preferredColorScheme(.dark)
}

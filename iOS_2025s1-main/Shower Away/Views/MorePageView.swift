//
//  MorePageView.swift
//  Shower Away
//
//  Created by 李靖 on 23/8/2024.
//

import SwiftUI
import Amplify

struct MorePageView: View {
    @Binding var appState: AppState
    @Binding var hasUserLoggedOut: Bool
    @State var showLogOutAlert = false  // State to control the alert presentation
    
    // Adaptive colors
    private var backgroundColor: Color {
        Color(.systemBackground)
    }
    
    private var cardBackgroundColor: Color {
        Color(.secondarySystemBackground)
    }
    
    private var textColor: Color {
        Color.primary
    }
    
    private var accentColor: Color {
        Color(red: 1.0, green: 0.6667, blue: 0.7333)
    }
    
    private var iconColor: Color {
        Color.gray
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    SectionHeaderView(title: "My Profile", systemImageName: "person.circle") {
                        ProfileView(appState: $appState, hasUserLoggedOut: $hasUserLoggedOut)
                    }
//                    SectionHeaderView(title: "News", systemImageName: "doc.text.magnifyingglass") {
//                        VerticalPagingView()
//                    }
                    SectionHeaderView(title: "About", systemImageName: "doc.text.magnifyingglass") {
                        AboutUsView()
                    }
                    SectionHeaderView(title: "FAQs", systemImageName: "questionmark.circle") {
                        FAQView()
                    }
                    SectionHeaderView(title: "Terms and Privacy", systemImageName: "doc.text") {
                        TermsAndPrivacyView()
                    }
                    SectionHeaderView(title: "Contact Us", systemImageName: "envelope") {
                        ContactUsView()
                    }
                    
                    // Log Out Button
                    Button(action: {
                        showLogOutAlert = true  // Show the logout confirmation alert
                    }) {
                        HStack {
                            Image(systemName: "arrow.backward.square")
                                .foregroundColor(.red)
                                .frame(width: 30, height: 30)
                            Text("Log Out")
                                .font(.headline)
                                .foregroundColor(.red)
                            Spacer()
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color(.secondarySystemBackground))
                        )
                    }
                    .alert(isPresented: $showLogOutAlert) {
                        Alert(
                            title: Text("Log Out"),
                            message: Text("Are you sure you want to log out?"),
                            primaryButton: .destructive(Text("Log Out")) {
                                logOut()  // Perform the logout action
                            },
                            secondaryButton: .cancel(Text("Cancel"))
                        )
                    }
                }
                .padding()
                .background(backgroundColor)
            }
            .navigationTitle("More")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    
    // Log Out Function
    private func logOut() {
        Task {
            do {
                try await Amplify.Auth.signOut()
                print("Successfully logged out")
                appState = AppState.authenticationRequired
            } catch {
                print("Failed to log out: \(error)")
            }
        }
    }
}

struct SectionHeaderView<Destination: View>: View {
    let title: String
    let systemImageName: String
    let destination: () -> Destination
    
    var body: some View {
        NavigationLink(destination: destination()) {
            HStack {
                Image(systemName: systemImageName)
                    .foregroundColor(.gray)
                    .frame(width: 30, height: 30)
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color(.secondarySystemBackground))
            )
        }
    }
}

struct MorePageView_Previews: PreviewProvider {
    static var previews: some View {
        MorePageView(appState: .constant(AppState.authenticated), hasUserLoggedOut: .constant(false))
    }
}

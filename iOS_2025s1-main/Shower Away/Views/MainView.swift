//
//  MainView.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import SwiftUI
import Amplify

struct MainView: View {
    @State private var appState: AppState = .loading  // Track the current state of the app
    @State private var hasUserLoggedOut = false


    var body: some View {
        Group {
            switch appState {
            case .loading:
                // Show a loading view
                VStack {
                    Image("Refresh_icon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                    ProgressView("Checking Authentication Status...")
                        .padding(.top, 20)
                }
            case .authenticated:
                ContentView(appState: $appState, hasUserLoggedOut: $hasUserLoggedOut)
            case .missingAttributes:
                InfoView(appState: $appState)
                    .background(Color.white.opacity(0.95))
                    .edgesIgnoringSafeArea(.all)
            case .authenticationRequired:
                AuthView(isAuthenticated: Binding(
                    get: { self.appState == .authenticated },
                    set: { isAuthenticated in
                        if isAuthenticated {
                            self.checkForMissingAttributes()
                        }
                    }
                ))
            }
        }
        .onAppear {
            if !hasUserLoggedOut {
               checkAuthenticationAndAttributes()
           }
        }
    }
    
    private func checkAuthenticationAndAttributes() {
        Task {
            do {
                // Step 1: Check if the user is authenticated
                let session = try await Amplify.Auth.fetchAuthSession()
                if session.isSignedIn {
                    // Step 2: Check if user attributes are complete
                    checkForMissingAttributes()
                } else {
                    DispatchQueue.main.async {
                        self.appState = .authenticationRequired
                    }
                }
            } catch {
                print("Failed to check authentication or fetch user attributes: \(error)")
                DispatchQueue.main.async {
                    self.appState = .authenticationRequired
                }
            }
        }
    }

    private func checkForMissingAttributes() {
        Task {
            do {
                let attributes = try await Amplify.Auth.fetchUserAttributes()
                let givenName = attributes.first(where: { $0.key == .givenName })?.value
                let familyName = attributes.first(where: { $0.key == .familyName })?.value

                DispatchQueue.main.async {
                    if givenName == nil || familyName == nil || givenName!.isEmpty || familyName!.isEmpty {
                        print("Missing attributes, showing InfoView")
                        self.appState = .missingAttributes
                    } else {
                        self.appState = .authenticated
                    }
                }
            } catch {
                print("Failed to fetch user attributes: \(error)")
                DispatchQueue.main.async {
                    self.appState = .authenticated  // Fallback to authenticated state
                }
            }
        }
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}

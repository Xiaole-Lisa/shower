//
//  AuthenticatorView.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import SwiftUI
import Amplify
import Authenticator
import AWSCognitoAuthPlugin

struct AuthView: View {
    @Binding var isAuthenticated: Bool

    private let theme = AuthenticatorTheme()
    private let buttonColor = Color.primary // Black in light mode, white in dark mode
    private let accentColor = Color(.gray)

    init(isAuthenticated: Binding<Bool>) {
        self._isAuthenticated = isAuthenticated
        
        // Dynamic Colors
        theme.colors.background.interactive = buttonColor
        theme.colors.foreground.interactive = accentColor
        theme.colors.border.interactive = buttonColor
        theme.components.button.primary.cornerRadius = 100
    }

    var body: some View {
        ZStack {
            Authenticator(
                totpOptions: .init(issuer: "Shower Away"),
                headerContent: {
                    Image("Refresh_Appicon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 100, height: 100)
                },
                footerContent: {
                    Text("© All Rights Reserved By Refresh.app")
                        .font(.footnote)
                        .foregroundColor(.gray)
                }
            ) { state in
                VStack {
                    Text("Welcome to Refresh.app!")
                }
                .padding()
                .onAppear {
                    isAuthenticated = true // User is authenticated, update the state
                }
            }
            .authenticatorTheme(theme)

        }
    }
}

struct AuthView_Previews: PreviewProvider {
    static var previews: some View {
        Group{
            AuthView(isAuthenticated: .constant(false))
            
            AuthView(isAuthenticated: .constant(false))
                .preferredColorScheme(/*@START_MENU_TOKEN@*/.dark/*@END_MENU_TOKEN@*/)
                .previewDisplayName("Dark Mode")
        }
        
    }
}

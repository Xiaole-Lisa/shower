//
//  ProfileView.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//

import SwiftUI
import Amplify

struct ProfileView: View {
    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var emailAddress: String = ""
    @State private var phoneNumber: String = ""
    @State private var country: String = ""
    @State private var state: String = ""
    @State private var isEditing = false
    @State private var showEditSheet = false
    @State private var showPasswordSheet = false
    @State private var updateError: String?
    @Binding var appState: AppState
    @Binding var hasUserLoggedOut: Bool

    var body: some View {
        VStack(spacing: 20) {
            // User Name with Icon
            HStack {
                Image(systemName: "person.fill")
                    .foregroundColor(.gray)
                    .font(.system(size: 35))
                Text("\(firstName) \(lastName)")
                    .font(.largeTitle)
                    .bold()
                Spacer()
            }
            .padding(.horizontal)

            // Personal Info Title and Edit Button
            HStack {
                Text("Personal Info")
                    .font(.title2)
                    .bold()
                Spacer()
                Button(action: {
                    showEditSheet.toggle()
                }) {
                    Text("Edit")
                        .font(.headline)
                        .bold()
                        .padding(10)
                        .background(Color.gray.opacity(0.3))
                        .foregroundColor(Color.primary)
                        .cornerRadius(8)
                }
            }
            .padding(.horizontal)

            VStack(alignment: .leading, spacing: 15) {
                // Email Address
                HStack {
                    Image(systemName: "envelope.fill")
                        .foregroundColor(.gray)
                    Text("Email Address")
                        .font(.headline)
                    Spacer()
                    Text(emailAddress)
                        .multilineTextAlignment(.trailing)
                        .foregroundColor(.secondary)
                }

                // Phone Number
                HStack {
                    Image(systemName: "phone.fill")
                        .foregroundColor(.gray)
                    Text("Phone Number")
                        .font(.headline)
                    Spacer()
                    Text(phoneNumber)
                        .multilineTextAlignment(.trailing)
                        .foregroundColor(.secondary)
                }

                // Country/Region
                HStack {
                    Image(systemName: "globe")
                        .foregroundColor(.gray)
                    Text("Country/Region")
                        .font(.headline)
                    Spacer()
                    Text(country)
                        .multilineTextAlignment(.trailing)
                        .foregroundColor(.secondary)
                }

                // State/Province
                HStack {
                    Image(systemName: "map.fill")
                        .foregroundColor(.gray)
                    Text("State/Province")
                        .font(.headline)
                    Spacer()
                    Text(state)
                        .multilineTextAlignment(.trailing)
                        .foregroundColor(.secondary)
                }
            }
            .padding()

            // Account & Password Section
            Text("Account & Password")
                .font(.title2)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
                .foregroundColor(.primary)
            
            VStack(alignment: .leading, spacing: 15) {
                // Change Password Option
                Button(action: {
                    showPasswordSheet.toggle()
                }) {
                    HStack {
                        Image(systemName: "touchid")
                            .foregroundColor(.gray)
                        Text("Change Password")
                            .font(.headline)
                            .foregroundColor(.primary)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(10)

                // Delete Account Option with NavigationLink
                NavigationLink(destination: AccountDeletionView(appState: $appState, hasUserLoggedOut: $hasUserLoggedOut)) {
                    HStack {
                        Image(systemName: "person.crop.circle.badge.minus")
                            .foregroundColor(.gray)
                        Text("Delete Account")
                            .font(.headline)
                            .foregroundColor(.primary)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .background(Color(UIColor.systemBackground))
                .cornerRadius(10)
            }
      
            Spacer()

            // Error Message
            if let updateError = updateError {
                HStack {
                    Image(systemName: "exclamationmark.triangle.fill")
                        .foregroundColor(.red)
                    Text(updateError)
                        .foregroundColor(.red)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                .padding()
                .background(Color.red.opacity(0.1))
                .cornerRadius(10)
                .padding(.horizontal)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .navigationTitle("My Profile")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear(perform: loadUserData)
        .sheet(isPresented: $showEditSheet) {
            EditProfileView(firstName: $firstName,
                            lastName: $lastName,
                            emailAddress: $emailAddress,
                            phoneNumber: $phoneNumber,
                            country: $country,
                            state: $state,
                            updateError: $updateError)
            .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showPasswordSheet) {
            ChangePasswordView(appState: $appState, hasUserLoggedOut: $hasUserLoggedOut)
                .presentationDragIndicator(.visible)
        }
        Spacer()
    }

    private func loadUserData() {
        Task {
            do {
                let attributes = try await Amplify.Auth.fetchUserAttributes()
                
                for attribute in attributes {
                    switch attribute.key {
                    case .givenName:
                        firstName = attribute.value
                    case .familyName:
                        lastName = attribute.value
                    case .email:
                        emailAddress = attribute.value
                    case .phoneNumber:
                        phoneNumber = attribute.value
                    case .locale:
                        country = attribute.value
                    case .zoneInfo:
                        state = attribute.value
                    default:
                        break
                    }
                }
            } catch {
                updateError = "Failed to load user data: \(error)"
            }
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ProfileView(appState: .constant(AppState.authenticated), hasUserLoggedOut: .constant(false))
        }
    }
}


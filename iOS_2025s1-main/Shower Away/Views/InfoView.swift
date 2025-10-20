//
//  InfoView.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import SwiftUI
import Amplify
struct InfoView: View {
    @Environment(\.colorScheme) var colorScheme
    private let buttonColor = Color(red: 0.0, green: 0.6824, blue: 0.5451)

    @State private var selectedTitle = "Mr"
    @State private var firstName: String = ""
    @State private var lastName: String = ""
    @State private var selectedCountry: Country = countryData.first(where: { $0.name == "United States" })!
    @State private var selectedRegion: Region = countryData.first(where: { $0.name == "United States" })!.regions.first!
    @State private var phoneNumber: String = ""
    @State private var agreedToTerms: Bool = false
    @State private var updateError: String?
    
    @Binding var appState: AppState  // Use the enum to update the app state

    var body: some View {
        ScrollView {
            VStack {
                Spacer()
                    .frame(height: 60)  // Adjust the height of the spacer to move the title down

                Text("Welcome")
                    .font(Font.custom("Inter-Medium", size: 32))
                    .foregroundColor(Color.primary)
                    .frame(minWidth: 225.00, minHeight: 39.00)
                
                VStack(alignment: .leading, spacing: 10) {
                    // Title Picker
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Title *")
                            .font(.caption)
                            .foregroundColor(Color.primary)
                        Picker("Title", selection: $selectedTitle) {
                            Text("Mr").tag("Mr")
                            Text("Ms").tag("Ms")
                            Text("Mrs").tag("Mrs")
                        }
                        .pickerStyle(MenuPickerStyle())
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .frame(height: 44)
                        .background(Color(UIColor.systemFill))
                        .cornerRadius(10)
                        .accentColor(Color.primary)
                    }

                    // First Name & Last Name
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text("First Name")
                                    .font(.caption)
                                    .foregroundColor(Color.primary)
                                Text("*")
                                    .foregroundColor(Color.red)
                            }
                            TextField("Given name", text: $firstName)
                                .padding()
                                .background(Color(UIColor.systemFill))
                                .cornerRadius(10)
                                .frame(height: 44)
                        }
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text("Last Name")
                                    .font(.caption)
                                    .foregroundColor(Color.primary)
                                Text("*")
                                    .foregroundColor(Color.red)
                            }
                            TextField("Surname", text: $lastName)
                                .padding()
                                .background(Color(UIColor.systemFill))
                                .cornerRadius(10)
                                .frame(height: 44)
                        }
                    }

                    // Country & State/Province
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text("Country")
                                    .font(.caption)
                                    .foregroundColor(Color.primary)
                                Text("*")
                                    .foregroundColor(Color.red)
                            }
                            Picker("Country", selection: $selectedCountry) {
                                ForEach(countryData, id: \.name) { country in
                                    Text(country.name).tag(country)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .padding()
                            .background(Color(UIColor.systemFill))
                            .cornerRadius(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .accentColor(Color.primary)
                            .onChange(of: selectedCountry) { newCountry in
                                selectedRegion = newCountry.regions.first ?? Region(name: "NA / Other", phoneCode: newCountry.code)
                            }
                        }
                        
                        Spacer()
                        
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text("State")
                                    .font(.caption)
                                    .foregroundColor(Color.primary)
                                Text("*")
                                    .foregroundColor(Color.red)
                            }
                            Picker("State", selection: $selectedRegion) {
                                ForEach(selectedCountry.regions, id: \.name) { region in
                                    Text(region.name).tag(region)
                                }
                            }
                            .pickerStyle(MenuPickerStyle())
                            .padding()
                            .background(Color(UIColor.systemFill))
                            .cornerRadius(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .accentColor(Color.primary)
                        }
                    }

                    // Phone Number
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text("Number")
                                    .font(.caption)
                                    .foregroundColor(Color.primary)
                                Text("*")
                                    .foregroundColor(Color.red)
                            }
                            HStack {
                                Picker("Mobile Code", selection: $selectedRegion.phoneCode) {
                                    Text(selectedRegion.phoneCode).tag(selectedRegion.phoneCode)
                                }
                                .pickerStyle(MenuPickerStyle())
                                .frame(width: 90)
                                .padding(10)
                                .background(Color(UIColor.systemFill))
                                .cornerRadius(10)
                                .accentColor(Color.primary)
                                TextField("Mobile", text: $phoneNumber)
                                    .padding()
                                    .background(Color(UIColor.systemFill))
                                    .cornerRadius(10)
                                    .frame(height: 44)
                            }
                        }
                    }

                    // Agreement Checkbox
                    HStack {
                        Button(action: {
                            agreedToTerms.toggle()
                        }) {
                            HStack {
                                Image(systemName: agreedToTerms ? "checkmark.square.fill" : "square")
                                    .foregroundColor(agreedToTerms ? Color.primary : .secondary)
                                    .font(.system(size: 20))

                                Text("Refresh.app follows the United States Privacy Principles and will never share details without your permission.")
                                    .font(.caption)
                                    .foregroundColor(Color.secondary)
                            }
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                    .padding(.top, 10)

                    // Error Message
                    if let updateError = updateError {
                        HStack(alignment: .center, spacing: 5) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                                .font(.system(size: 20))

                            Text(updateError)
                                .foregroundColor(.red)
                                .font(.system(size: 14))
                                .lineLimit(1)
                                .truncationMode(.tail)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(8)
                        .frame(maxWidth: 600, alignment: .leading)
                    }

                    // Sign Up Button
                    Button(action: {
                        Task {
                            await updateUserAttributes()
                        }
                    }) {
                        Text("Finish")
                            .frame(maxWidth: .infinity)
                            .padding(13)
                            .foregroundColor(colorScheme == .dark ? .black : .white)
                            .background(Color.primary)
                            .cornerRadius(30)
                    }
                }
                .padding(.horizontal, 30)
                .frame(maxWidth: 600)
            }
        }
        .background(Color(UIColor.systemBackground))
    }

    private func updateUserAttributes() async {
        // Reset error
        updateError = nil

        // Validation
        guard !firstName.isEmpty else {
            updateError = "First Name is required"
            return
        }

        guard !lastName.isEmpty else {
            updateError = "Last Name is required"
            return
        }
        
        guard !phoneNumber.isEmpty else {
            updateError = "Phone Number is required"
            return
        }

        guard agreedToTerms else {
            updateError = "You must agree to the terms"
            return
        }

        let phone = selectedRegion.phoneCode + phoneNumber

        let attributes = [
            AuthUserAttribute(.name, value: selectedTitle),
            AuthUserAttribute(.phoneNumber, value: phone),
            AuthUserAttribute(.givenName, value: firstName),
            AuthUserAttribute(.familyName, value: lastName),
            AuthUserAttribute(.locale, value: selectedCountry.name),
            AuthUserAttribute(.zoneInfo, value: selectedRegion.name)
        ]

        do {
            let result = try await Amplify.Auth.update(userAttributes: attributes)
            
            DispatchQueue.main.async {
                self.appState = .authenticated
            }

        } catch let error as AuthError {
            updateError = "Failed to update user attributes: \(error)"
            print("Update attribute failed with error \(error)")
        } catch {
            updateError = "Unexpected error: \(error)"
            print("Unexpected error: \(error)")
        }
    }
}

struct InfoView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            InfoView(appState: .constant(.authenticated))
                .previewDevice("iPhone 14 Pro")
                .previewDisplayName("iPhone 14 Pro")
            
            InfoView(appState: .constant(.authenticated))
                .previewDevice("iPhone SE (2nd generation)")
                .previewDisplayName("iPhone SE (2nd generation)")
            
            InfoView(appState: .constant(.authenticated))
                .preferredColorScheme(.dark)
                .previewDevice("iPhone 14 Pro")
                .previewDisplayName("Dark Mode - iPhone 14 Pro")
        }
    }
}


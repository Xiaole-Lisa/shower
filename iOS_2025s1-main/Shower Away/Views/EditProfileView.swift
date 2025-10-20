//
//  EditProfileView.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//
import SwiftUI
import Amplify

struct EditProfileView: View {
    @Environment(\.colorScheme) var colorScheme
    @Binding var firstName: String
    @Binding var lastName: String
    @Binding var emailAddress: String
    @Binding var phoneNumber: String
    @Binding var country: String
    @Binding var state: String
    @Binding var updateError: String?

    @Environment(\.presentationMode) var presentationMode

    var body: some View {
        VStack(spacing: 20) {
            // Buttons at the Top
            HStack {
                // Cancel Button
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Text("Cancel")
                        .frame(width: 100, height: 40)
                        .background(Color(.systemGray4))
                        .foregroundColor(.white)
                        .cornerRadius(20)
                }
                Spacer()

                // Save Button
                Button(action: {
                    Task {
                        await saveChanges()
                    }
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Text("Save")
                        .frame(width: 100, height: 40)
                        .background(Color.primary)
                        .foregroundColor(colorScheme == .dark ? .black : .white)
                        .cornerRadius(20)
                }
            }
            .padding(.horizontal)

            // Personal Info Title
            Text("Personal Info")
                .font(.title)
                .bold()
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal)
            
            // Editable User Name with First and Last Name on the same line
            HStack {
                VStack(alignment: .leading, spacing: 5) {
                    Text("First Name")
                        .font(.headline)
                        .foregroundColor(.primary)
                    TextField("First Name", text: $firstName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .foregroundColor(.primary)
                        .cornerRadius(5)
                }

                Spacer()

                VStack(alignment: .leading, spacing: 5) {
                    Text("Last Name")
                        .font(.headline)
                        .foregroundColor(.primary)
                    TextField("Last Name", text: $lastName)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .foregroundColor(.primary)
                        .cornerRadius(5)
                }
            }
            .padding(.horizontal)

            VStack(alignment: .leading, spacing: 15) {
                // Non-Editable Email Address
                HStack {
                    Text("Email Address")
                        .font(.headline)
                    Spacer()
                    Text(emailAddress)
                        .foregroundColor(.secondary)
                        .padding()
                        .background(Color(UIColor.systemFill))
                        .cornerRadius(10)
                        .frame(maxWidth: .infinity, alignment: .trailing)
                        .multilineTextAlignment(.trailing)
                }

                // Editable Phone Number
                HStack {
                    Text("Phone Number")
                        .font(.headline)
                    Spacer()
                    TextField("Phone Number", text: $phoneNumber)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .foregroundColor(.secondary)
                        .cornerRadius(5)
                        .frame(width: 190)
                        .multilineTextAlignment(.trailing)
                }

                // Editable Country/Region
                HStack {
                    Text("Country/Region")
                        .font(.headline)
                    Spacer()
                    TextField("Country/Region", text: $country)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .foregroundColor(.secondary)
                        .cornerRadius(5)
                        .frame(width: 190)
                        .multilineTextAlignment(.trailing)
                }

                // Editable State/Province
                HStack {
                    Text("State/Province")
                        .font(.headline)
                    Spacer()
                    TextField("State/Province", text: $state)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .foregroundColor(.secondary)
                        .cornerRadius(5)
                        .frame(width: 190)
                        .multilineTextAlignment(.trailing)
                }
            }
            .padding()

            Spacer()
        }
        .padding()
        .background(Color(.systemBackground))
        .navigationTitle("Edit Profile")
        .navigationBarTitleDisplayMode(.inline)
        
        Spacer()
    }

    private func saveChanges() async {
        // Perform the necessary update logic here
        do {
            let attributes = [
                AuthUserAttribute(.givenName, value: firstName),
                AuthUserAttribute(.familyName, value: lastName),
                AuthUserAttribute(.phoneNumber, value: phoneNumber),
                AuthUserAttribute(.locale, value: country),
                AuthUserAttribute(.zoneInfo, value: state)
            ]

            let _ = try await Amplify.Auth.update(userAttributes: attributes)
        } catch let error as AuthError {
            updateError = "Failed to update user attributes. Please try again later."
        } catch {
            updateError = "Unexpected error. Please try again later."
        }
    }
}

struct EditProfileView_Previews: PreviewProvider {
    static var previews: some View {
        Group{
            EditProfileView(
                firstName: .constant("Peter"),
                lastName: .constant("Test"),
                emailAddress: .constant("hello@refresh.app"),
                phoneNumber: .constant("+61043052518"),
                country: .constant("US"),
                state: .constant("-"),
                updateError: .constant(nil)
            )
            .previewDisplayName("Light Mode")
            
            EditProfileView(
                firstName: .constant("Peter"),
                lastName: .constant("Test"),
                emailAddress: .constant("hello@refresh.app"),
                phoneNumber: .constant("+61043052518"),
                country: .constant("US"),
                state: .constant("-"),
                updateError: .constant(nil)
            )
            .preferredColorScheme(.dark)
            .previewDisplayName("Dark Mode")
        }
        
    }
}

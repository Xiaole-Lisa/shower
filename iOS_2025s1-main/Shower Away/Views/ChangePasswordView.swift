import SwiftUI
import Amplify

struct ChangePasswordView: View {
    @State private var currentPassword: String = ""
    @State private var newPassword: String = ""
    @State private var confirmPassword: String = ""
    @State private var changePasswordError: String? = nil
    @State private var isLoading: Bool = false
    @State private var showSuccessAlert: Bool = false
    @Environment(\.presentationMode) var presentationMode
    @Environment(\.colorScheme) var colorScheme
    @Binding var appState: AppState
    @Binding var hasUserLoggedOut: Bool

    var body: some View {
        NavigationView {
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
                        validateAndChangePassword()
                    }) {
                        if isLoading {
                            ProgressView()
                                .frame(width: 100, height: 40)
                                .background(Color.gray)
                                .foregroundColor(.white)
                                .cornerRadius(20)
                        } else {
                            Text("Save")
                                .frame(width: 100, height: 40)
                                .background(Color.primary)
                                .foregroundColor(colorScheme == .dark ? .black : .white)
                                .cornerRadius(20)
                        }
                    }
                    .disabled(isLoading)
                }
                .padding(.horizontal)

                // Title
                Text("Change Password")
                    .font(.title)
                    .bold()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                HStack {
                    Image(systemName: "exclamationmark.shield")
                        .foregroundColor(.gray)
                    Text("Please enter your current password and choose a new password.")
                        .font(.subheadline)
                        .multilineTextAlignment(.leading)
                }
                .padding(.horizontal)

                // Current Password Field
                passwordField(title: "Current Password", placeholder: "Enter current password", text: $currentPassword)

                // New Password Field
                passwordField(title: "New Password", placeholder: "Enter new password", text: $newPassword)

                // Confirm Password Field
                passwordField(title: "Confirm New Password", placeholder: "Re-enter new password", text: $confirmPassword)

                // Error Message
                if let error = changePasswordError {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.red)
                        Text(error)
                            .foregroundColor(.red)
                            .font(.footnote)
                            .multilineTextAlignment(.leading)
                    }
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(10)
                    .padding(.horizontal)
                }

                Spacer()
            }
            .padding(.vertical)
            .padding(.horizontal) // 添加水平 padding，使得和 EditProfileView 的边距一致
            .navigationBarTitleDisplayMode(.inline)
            .alert(isPresented: $showSuccessAlert) {
                Alert(
                    title: Text("Success"),
                    message: Text("Your password has been changed successfully."),
                    dismissButton: .default(Text("OK"), action: {
                        Task {
                            await signOutAfterPasswordChange()
                        }
                    })
                )
            }
        }
    }

    @ViewBuilder
    private func passwordField(title: String, placeholder: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.headline)
                .padding(.horizontal)
            SecureField(placeholder, text: text)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal)
        }
    }

    private func validateAndChangePassword() {
        if newPassword != confirmPassword {
            changePasswordError = "New passwords do not match."
        } else if currentPassword.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty {
            changePasswordError = "Please enter your current password and new password."
        } else if newPassword.count < 10 {
            changePasswordError = "New password must be at least 10 characters long."
        } else {
            isLoading = true
            changePassword(oldPassword: currentPassword, newPassword: newPassword)
        }
    }

    private func changePassword(oldPassword: String, newPassword: String) {
        Task {
            do {
                try await Amplify.Auth.update(oldPassword: oldPassword, to: newPassword)
                isLoading = false
                showSuccessAlert = true
            } catch let error as AuthError {
                isLoading = false
                handlePasswordChangeError(error)
            } catch {
                isLoading = false
                changePasswordError = "Something went wrong. Please try again later."
            }
        }
    }

    private func signOutAfterPasswordChange() async {
        do {
            try await Amplify.Auth.signOut()
            DispatchQueue.main.async {
               hasUserLoggedOut = true
               appState = .authenticationRequired
           }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                appState =  .authenticationRequired
            }
            
        } catch {
            changePasswordError = "Failed to sign out. Please try again later."
        }
    }

    private func handlePasswordChangeError(_ error: AuthError) {
        switch error {
        case .service(_, _, _):
            changePasswordError = "We're currently experiencing some issues. Please try again later."
        case .configuration(_, _, _):
            changePasswordError = "There is a configuration issue with your account. Please contact support for assistance."
        case .validation(_, _, _, _):
            changePasswordError = "The new password does not meet security requirements. Please use a stronger password."
        case .unknown(_, _):
            if error.errorDescription.contains("not authorized") {
                changePasswordError = "Current password is incorrect. Please try again."
            } else {
                changePasswordError = "An unknown error occurred. Please try again later or contact support."
            }
        default:
            changePasswordError = "Something went wrong. Please try again later."
        }
    }
}

#Preview {
    ChangePasswordView(appState: .constant(AppState.authenticated), hasUserLoggedOut: .constant(false))
}
#Preview("Dark Mode"){
    ChangePasswordView(appState: .constant(AppState.authenticated), hasUserLoggedOut: .constant(false))
        .preferredColorScheme(.dark)
}

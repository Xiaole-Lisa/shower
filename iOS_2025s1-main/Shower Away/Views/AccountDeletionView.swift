import SwiftUI
import Amplify

struct AccountDeletionView: View {
    @Environment(\.colorScheme) var colorScheme
    @State private var isConfirmed = false
    @State private var showAlert = false
    @State private var showPolicySheet = false
    @State private var deleteError: String?
    @Binding var appState: AppState
    @Binding var hasUserLoggedOut: Bool

    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Title
            Text("Request Account Deletion")
                .font(.title2)
                .bold()
                .padding(.top, 20)

            // Explanation of requirements
            Text("To ensure the safety of your account, please ensure you meet the following conditions before submitting a deletion request:")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .padding(.top)

            // Conditions list
            VStack(alignment: .leading, spacing: 15) {
                // Condition 1: Account Safety
                Text("1. Account is in a safe status")
                    .font(.headline)
                    .bold()
                Text("The account must be owned by you and in normal usage status, without records of being compromised, violated policies, or being banned.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                // Condition 2: No Pending Disputes
                Text("2. No pending disputes or reports")
                    .font(.headline)
                    .bold()
                Text("All ongoing disputes or reports must be resolved, and no pending issues should be associated with your account.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)

                // Condition 3: Completed Reservations
                Text("3. All reservations must be completed")
                    .font(.headline)
                    .bold()
                Text("Ensure all bookings have ended, and all reservations are completed or cancelled. Once the account is deleted, you will not be able to recover it. If needed, please contact the hotel and our support team in advance.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.horizontal)

            Spacer()

            // Agreement checkbox and deletion info link
            VStack(alignment: .leading, spacing: 5) {
                HStack(alignment: .center, spacing: 5) {
                    Button(action: {
                        isConfirmed.toggle()
                    }) {
                        Image(systemName: isConfirmed ? "checkmark.circle.fill" : "circle")
                            .foregroundColor(isConfirmed ? Color.primary : .gray)
                    }
                    
                    Text("I have read and agree to the")
                        .foregroundColor(.primary)
                        .layoutPriority(1)
                }
                
                Button(action: {
                    showPolicySheet.toggle()
                }) {
                    Text("\"Refresh.app Account Deletion Policy\"")
                        .foregroundColor(Color(red: 0.0, green: 0.2, blue: 0.5)) // 深蓝色
                        .underline()
                        .layoutPriority(2)
                }
            }
            .padding(.horizontal)


            // Error Message
            if let error = deleteError {
                Text(error)
                    .foregroundColor(.red)
                    .padding()
                    .background(Color.red.opacity(0.1))
                    .cornerRadius(10)
                    .padding(.horizontal)
            }

            // Next button
            Button(action: {
                if isConfirmed {
                    showAlert = true
                } else {
                    showAlert = true
                }
            }) {
                Text("Next")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isConfirmed ? Color.primary : Color.gray)
                    .foregroundColor(colorScheme == .dark ? .black : .white)
                    .cornerRadius(35)
                    .padding(.horizontal)
            }
            .disabled(!isConfirmed)
            .alert(isPresented: $showAlert) {
                if isConfirmed {
                    return Alert(
                        title: Text("Account Deletion"),
                        message: Text("Proceeding will delete your account permanently. Are you sure you want to continue?"),
                        primaryButton: .destructive(Text("Yes, Delete")) {
                            deleteAccount()
                        },
                        secondaryButton: .cancel()
                    )
                } else {
                    return Alert(
                        title: Text("Confirmation Required"),
                        message: Text("Please confirm that you have read and agreed to the terms before proceeding."),
                        dismissButton: .default(Text("OK"))
                    )
                }
            }

        }
        .padding()
        .background(Color(.systemBackground))
        .navigationTitle("Account Deletion")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showPolicySheet, onDismiss: {
            isConfirmed = true
        }) {
            AccountDeletionPolicyView()
        }
    }

    private func deleteAccount() {
        Task {
            do {
                try await Amplify.Auth.deleteUser()
                
                DispatchQueue.main.async {
                    appState =  .authenticationRequired
                    hasUserLoggedOut = true
                }
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    appState =  .authenticationRequired
                }
            } catch let error as AuthError {
                deleteError = "Failed to delete account: \(error.errorDescription)"
                print("Account deletion failed with error: \(error)")
            } catch {
                deleteError = "Unexpected error occurred. Please try again later."
                print("Unexpected error: \(error)")
            }
        }
    }

}

#Preview {
    AccountDeletionView(appState: .constant(AppState.authenticated), hasUserLoggedOut: .constant(false))
}
#Preview("Dark Mode") {
    AccountDeletionView(appState: .constant(AppState.authenticated), hasUserLoggedOut: .constant(false))
        .preferredColorScheme(.dark)
}


//
//  AccountDeletionPolicyView.swift
//  Shower Away
//
//  Created by 李靖 on 3/10/2024.
//

import SwiftUI

struct AccountDeletionPolicyView: View {
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 15) {
                    //
                    Image("Refresh_Appicon")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 70, height: 70)
                    
                    // Title
                    Text("Refresh.app Account Deletion Policy")
                        .font(.title2)
                        .bold()
                        .padding(.top, 20)
                    
                    // Important Notice
                    Text("[Important] Deleting your Refresh.app account is an irreversible action. Once your account is deleted, you will lose access to all data, bookings, and services associated with the account.")
                        .font(.headline)
                        .foregroundColor(.red)
                        .padding(.bottom, 10)
                    
                    // Data Loss
                    Text("1. Data Loss")
                        .font(.headline)
                        .bold()
                    Text("Upon account deletion, all data related to your bookings, preferences, and personal information will be permanently deleted. It will not be possible to recover this information once the deletion process is complete.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    // Service Unavailability
                    Text("2. Service Unavailability")
                        .font(.headline)
                        .bold()
                    Text("Once your account is deleted, you will not be able to use any of the services provided by Refresh.app, including booking new reservations or accessing previous bookings.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    // Data Backup
                    Text("3. Data Backup")
                        .font(.headline)
                        .bold()
                    Text("We strongly recommend that you back up any important data before proceeding with the account deletion process, as all information will be permanently lost.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    // Legal Compliance
                    Text("4. Legal Compliance")
                        .font(.headline)
                        .bold()
                    Text("Refresh.app will comply with all applicable legal requirements regarding the retention and deletion of your personal data. Upon account deletion, relevant logs and data may be retained for a legally specified period, after which they will be permanently deleted.")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding()
            }
            .navigationTitle("Account Deletion Policy")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        // Close the sheet
                        presentationMode.wrappedValue.dismiss()
                    }
                }
            }
        }
    }
}
#Preview {
    AccountDeletionPolicyView()
}

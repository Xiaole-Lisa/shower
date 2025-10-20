//
//  ContactUsView.swift
//  Shower Away
//
//  Created by 李靖 on 3/9/2024.
//

import SwiftUI

struct ContactUsView: View {
    var body: some View {
        VStack {
            
            Image("Refresh_Appicon")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                
            VStack(alignment: .leading, spacing: 20) {
                // Address
                HStack(alignment: .top) {
                   Image(systemName: "mappin.and.ellipse")
                        .foregroundColor(Color.primary) // Your accent color
                       .padding(.top, 4) // Add some padding to vertically align with the text
                   VStack(alignment: .leading) {
                       Text("1225 Cypress Ave")
                       Text("Ste 3 #V825")
                       Text("Los Angeles")
                       Text("CA 90065")
                   }
                   .font(.body)
                   .foregroundColor(.primary)
                   .onTapGesture {
                       openMaps()
                   }
               }
                
                // Phone Number
                HStack {
                    Image(systemName: "phone.fill")
                        .foregroundColor(Color.primary) // Your accent color
                    Text("(323) 423-8550 (24 Hour customer support from our launch)")
                        .font(.body)
                        .foregroundColor(.primary)
                        .onTapGesture {
                            callPhoneNumber()
                        }
                }
                
                // Email
                HStack {
                    Image(systemName: "envelope.fill")
                        .foregroundColor(Color.primary) // Your accent color
                    Text("hello@refresh.app")
                        .font(.body)
                        .foregroundColor(.primary)
                        .underline()
                        .onTapGesture {
                            sendEmail()
                        }
                }
                
                
                // Website Link
                HStack {
                    Image(systemName: "link")
                        .foregroundColor(Color.primary) // Your accent color
                    Text("Refresh.app")
                        .font(.body)
                        .foregroundColor(Color(red: 0.639, green: 0.561, blue: 0.219))
                        .underline()
                        .onTapGesture {
                            openWebsite()
                        }
                }
                
            }
            .padding()
            .background(Color(.systemBackground))
            .cornerRadius(15)
            .shadow(radius: 3)
            
            Spacer()
        }
        .padding()
        .navigationTitle("Contact Us")
    }

    // Function to open maps with the updated address
    private func openMaps() {
        let address = "1225 Cypress Ave, Ste 3 #V825, Los Angeles, CA 90065"
        let encodedAddress = address.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let url = URL(string: "http://maps.apple.com/?q=\(encodedAddress)")!
        if UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
        }
    }

    // Function to initiate a phone call
    private func callPhoneNumber() {
        let phoneNumber = "2132386801"
        if let url = URL(string: "tel://\(phoneNumber)") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        }
    }

    // Function to send an email
    private func sendEmail() {
        let email = "hello@refresh.app"
        if let url = URL(string: "mailto:\(email)") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        }
    }
    
    // Function to open the website
    private func openWebsite() {
        if let url = URL(string: "https://refresh.app") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            }
        }
    }
}

struct ContactUsView_Previews: PreviewProvider {
    static var previews: some View {
        Group{
            NavigationView {
                ContactUsView()
            }
            
            NavigationView {
                ContactUsView()
            }
            .preferredColorScheme(.dark)
            .previewDisplayName("Dark Mode")
        }
        
    }
}


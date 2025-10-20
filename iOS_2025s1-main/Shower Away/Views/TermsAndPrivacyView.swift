//
//  TermsAndPrivacyView.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//

import SwiftUI

func makeTermsText() -> AttributedString {
    var text = AttributedString("""
    • As a hotel guest, your contract is with the hotel and you are required to follow hotel rules, including being at least 21 years of age, providing the hotel with ID (Passport or a U.S. drivers license) and a physical credit card for payment and a deposit on check-in.
    
    • Reservations are subject to availability and you require an email confirmation from Refresh.app before you may check-in. The hotel has the right to decline your reservation at any time.
    
    • Unless otherwise agreed in writing, a maximum of two people are included. The room will only be available during the reserved timeframe (e.g. 1 PM to 4 PM). You must check-out before your time expires (e.g. 4 PM), or the hotel may charge the overnight room rate.
    
    • If you fail to check-in or cancel your reservation, you will be required to provide credit card details for all future reservations. To cancel your reservation, please use the app or contact our 24 Hour Customer Service.
    """)

    if let range = text.range(of: "24 Hour Customer Service") {
        text[range].link = URL(string: "https://www.refresh.app/call/")
        text[range].foregroundColor = .blue
        text[range].underlineStyle = .single
    }

    return text
}

func makePrivacyText() -> AttributedString {
    var text = AttributedString("""
    Refresh.app only collects reservation details to streamline your hotel check-in and seek your feedback after your stay. We follow the California Consumer Privacy Act (CCPA) and will never share or sell your details without your permission. Our reservation process follows the highest standards (ISO/IEC 27001:2022).
    """)

    if let ccpaRange = text.range(of: "California Consumer Privacy Act") {
        text[ccpaRange].link = URL(string: "https://oag.ca.gov/privacy/ccpa")
        text[ccpaRange].foregroundColor = .blue
        text[ccpaRange].underlineStyle = .single
    }

    if let isoRange = text.range(of: "ISO/IEC 27001:2022") {
        text[isoRange].link = URL(string: "https://www.iso.org/standard/27001")
        text[isoRange].foregroundColor = .blue
        text[isoRange].underlineStyle = .single
    }

    return text
}



struct TermsAndPrivacyView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                // Section 1 - Terms
                CardView {
                    VStack(alignment: .leading, spacing: 10) {
                        
                        Image("Refresh_Appicon")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 70, height: 70)
                        Text("Terms")
                            .font(.title)
                            .bold()
                            .foregroundColor(.primary)
                        
                        Text(makeTermsText())
                    }
                    .padding()
                }
                
                // Section 2 - Privacy Policy
                CardView {
                    VStack(alignment: .leading, spacing: 10) {
                        Image(systemName: "hand.raised.square.on.square.fill")
                            .font(.system(size: 35))
                        Text("Privacy Policy")
                            .font(.title)
                            .bold()
                            .foregroundColor(.primary)
                        
                        Text(makePrivacyText())
                    }
                    .padding()
                }
            }
            .padding()
        }
        .navigationTitle("Terms and Privacy")
    }
}

struct TermsAndPrivacyView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            TermsAndPrivacyView()
        }
    }
}

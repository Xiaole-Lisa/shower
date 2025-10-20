//
//  FAQView.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//
import SwiftUI

struct FAQView: View {
    @State private var faqItems: [FAQItem] = [
        FAQItem(question: "What is Refresh.app?",
                        answer: "Refresh.app allows you to book hotel rooms for up to three hours. Your room key gives you access to free wifi and luxury amenities, like the hotel swimming pool.",
                        iconName: "building.2.fill"),
                
                FAQItem(question: "Can I book a room for just a few hours?",
                        answer: "Yes! Refresh.app specializes in short stays, giving you the flexibility to book a room for up to three hours.",
                        iconName: "clock.fill"),
                
                FAQItem(question: "What amenities are included with my booking?",
                        answer: "Enjoy all the amenities of an overnight guest, including access to the best swimming pool, luxurious in-room showers with fluffy white towels, and a work desk in your hotel room with free wifi.",
                        iconName: "bed.double.fill"),
                
                FAQItem(question: "What are your customer service options?",
                        answer: "You can book anytime on the app. Our customer service is available 24/7 following our launch. Simply SMS or call us on (323) 423-8550. You can also drop us a line: hello@refresh.app.",
                        iconName: "phone.fill"),
                
                
                FAQItem(question: "What happens if I am running late?",
                        answer: "You have a three-hour window (e.g. between 10 AM and 1 PM). If you are running late, simply SMS or call us on (323) 423-8550, advise when you expect to arrive and we will endeavour to keep your reservation with the hotel.",
                        iconName: "exclamationmark.triangle.fill"),
                
                FAQItem(question: "What is the booking process?",
                        answer: "Reserve your room. Check-in by showing ID and providing a physical credit card for payment.",
                        iconName: "checkmark.circle.fill"),
                
                FAQItem(question: "What happens if I need more time?",
                        answer: "If you require more than the timeframe you paid for, simply SMS or call us on (323) 423-8550, advise when you would like to check out and we will check if this is available and, if so, if we can offer you a discount on the usual rate.",
                        iconName: "hourglass"),
                
                FAQItem(question: "May I cancel my booking?",
                        answer: "Yes and there is no cancellation fee. Please cancel your reservation within this app.",
                        iconName: "xmark.circle.fill"),
                
                FAQItem(question: "Why is the availability so limited?",
                        answer: "We are a new start-up and will have hotels available in Los Angeles from our launch. Contact us and let us know where you would like Refresh.app to be available in the future.",
                        iconName: "network"),
                
                FAQItem(question: "May I use the room for a party?",
                        answer: "Absolutely not. We have zero tolerance for behaviour which disturbs other guests, is illegal or breaks hotel rules and appropriate action will be taken, including forfeiting any bond. Refresh.app is only available for up to 2 people (unless otherwise specified) and only for the selected timeframe. You are bound by the same rules which apply to all hotel guests.",
                        iconName: "person.3.fill"),
                
                FAQItem(question: "Is the hotel room clean and private?",
                        answer: "Yes. Like all luxury hotel room reservations, with Refresh.app you receive your hotel room key upon check-in, which gives you private access to your room during your three-hour window. As you would expect, the room is professionally cleaned by hotel housekeepers, so it is clean and fresh, ready for you to relax and have a fantastic experience.",
                        iconName: "checkmark.shield.fill")
    ]
    
    @State private var showTermsAndPrivacySheet = false // State to control the sheet presentation
        
    var body: some View {
        ScrollView {
            VStack(spacing: 10) {
                ForEach(faqItems.indices, id: \.self) { index in
                    FAQItemView(faqItem: $faqItems[index], showTermsAndPrivacySheet: $showTermsAndPrivacySheet)
                        .padding()
                        .background(Color(.systemBackground))
                        .cornerRadius(10)
                        .shadow(radius: 2)
                }
            }
            .padding()
        }
        .navigationTitle("FAQs")
        .sheet(isPresented: $showTermsAndPrivacySheet) {
            TermsAndPrivacyView()
                .presentationDragIndicator(.visible)
                .presentationDetents([.medium, .large])
        }
    }
}

struct FAQItemView: View {
    @Binding var faqItem: FAQItem
    @Binding var showTermsAndPrivacySheet: Bool
    @State private var processedAnswer: Text = Text("")

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: faqItem.iconName)
                    .foregroundColor(.accentColor)
                Text(faqItem.question)
                    .font(.headline)
                    .onTapGesture {
                        withAnimation {
                            faqItem.isExpanded.toggle()
                        }
                    }
                Spacer()
                Image(systemName: faqItem.isExpanded ? "chevron.up" : "chevron.down")
                    .foregroundColor(.secondary)
                    .onTapGesture {
                        withAnimation {
                            faqItem.isExpanded.toggle()
                        }
                    }
            }
            
            if faqItem.isExpanded {
                processedAnswer
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .padding(.top, 5)
                    .onTapGesture {
                        if faqItem.answer.contains("Terms and Conditions") {
                            showTermsAndPrivacySheet = true
                        }
                    }
                    .onAppear {
                        highlightTermsAndConditions()
                    }
            }
        }
    }
    
    private func highlightTermsAndConditions() {
        let fullText = faqItem.answer
        let termsText = "Terms and Conditions"
        
        if let range = fullText.range(of: termsText) {
            let beforeText = String(fullText[..<range.lowerBound])
            let afterText = String(fullText[range.upperBound...])
            
            processedAnswer = Text(beforeText) +
                              Text(termsText)
                                .foregroundColor(.accentColor)
                                .bold() +
                              Text(afterText)
        } else {
            processedAnswer = Text(fullText)
        }
    }
}

struct FAQView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            FAQView()
        }
    }
}

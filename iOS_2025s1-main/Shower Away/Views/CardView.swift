//
//  CardView.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//

import SwiftUI

struct CardView<Content: View>: View {
    let content: Content
    
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }
    
    var body: some View {
        content
            .background(Color(.systemBackground))
            .cornerRadius(15)
            .shadow(radius: 3)
    }
}

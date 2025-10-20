//
//  FAQItem.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//

import Foundation

struct FAQItem: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
    let iconName: String
    var isExpanded: Bool = false
}

//
//  HotelFee.swift
//  Shower Away
//
//  Created by 550w on 28/4/2025.
//

import Foundation

struct HotelFee: Decodable {
    let date: String            // Date like: "2025-06-01"

    let sortKey: String         // SK like: "DATE#2025-06-01#SLOT#08:00-11:00"
    
    let timeSlot: String        // Slot like: "08:00-11:00"

    let partitionKey: String    // PK like: "HOTEL#SFO001"

    let fee: Double             // Fee like: 16.81

    enum CodingKeys: String, CodingKey {
        case date = "Date"
        case sortKey = "SK"
        case timeSlot = "Slot"
        case partitionKey = "PK"
        case fee = "Fee"
    }
}

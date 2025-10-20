//
//  Hotel.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import Foundation

struct Hotel: Identifiable, Decodable {
    // `Identifiable` protocol is used to uniquely identify each instance of `Hotel`, making it easier to use in SwiftUI lists.
    // `Decodable` protocol allows this struct to be decoded from external data formats like JSON.

    let id = UUID()
    // `id` is automatically generated as a unique identifier for each `Hotel` instance using the UUID() function.

    let hotelName: String
    
    let hotelDescription: String
    // `hotelDescription` holds the description of the hotel, such as details about the hotel's facilities, services, etc.

    let hotelArea: String
    // `hotelArea` represents the geographical area or neighborhood where the hotel is located.

    let hotelID: String
    // `hotelID` stores a unique numerical identifier for each hotel, which can be used for referencing the hotel in a database or API.
    // e.g. SFO001

    let hotelLatitude: Double
    // `hotelLatitude` stores the latitude of the hotel's location in geographical coordinates.

    let hotelLocation: String
    // `hotelLocation` contains a text description of the hotel's address or general location.

    let hotelLongitude: Double
    // `hotelLongitude` stores the longitude of the hotel's location in geographical coordinates.

    let rackRate: Double
    
    let discount: String
    
    let fees: Double
    
    let refreshRate: Double
    
    let stars: Double
    
    let website: String
    
    let googleMapsLink: String
    
    let guests: Int
    
    let bedroomImg: String?
    
    let deskImg: String?
    
    let showerImg: String?
    
    let poolImg: String?


    // Enum to map JSON keys to property names for decoding purposes.
    enum CodingKeys: String, CodingKey {
        // These keys match the JSON field names and map them to corresponding Swift property names.
        case hotelName = "Hotel"
        case hotelDescription = "Description"
        case hotelArea = "Area"
        case hotelID = "id"
        case hotelLatitude = "Latitude"
        case hotelLocation = "Address"
        case hotelLongitude = "Longitude"
        case rackRate = "Rack_rate"
        case discount = "Discount"
        case fees = "Fees"
        case refreshRate = "Refresh"
        case stars = "Stars"
        case website = "Website"
        case googleMapsLink = "Google_Maps_Link"
        case guests = "Guests"
        case bedroomImg = "Bedroom"
        case deskImg = "Desk"
        case showerImg = "Shower"
        case poolImg = "Pool"
    }
    // The enum allows the `Decodable` protocol to map JSON fields like `Hotel_Description` to Swift properties like `hotelDescription`.
}

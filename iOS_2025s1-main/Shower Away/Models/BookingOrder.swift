//
//  BookingOrder.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import Foundation

// `BookingStatus` is an enum that represents the possible statuses of a booking order.
// It conforms to `Codable`, which makes it easily encodable and decodable from and to a JSON format.
enum BookingStatus: String, Codable {
    case requested = "REQUESTED"
    case confirmed = "CONFIRMED"
    case cancelled = "CANCELLED"
    case complete = "COMPLETED"
}

// `BookingOrder` is a struct that represents a hotel booking order in the "Shower Away" app.
// This struct conforms to `Identifiable`, which allows SwiftUI to uniquely identify each booking by `id`.
// It also conforms to `Codable` so that it can be easily serialized and deserialized (encoded/decoded) to/from JSON data.
struct BookingOrder: Identifiable, Codable {
    var id: String { bookingId }
    // The `id` property is computed to return `bookingId`, which uniquely identifies the booking.
    
    let bookingId: String
    // Unique identifier for the booking order.
    
    let bookedAt: String
    // Date and time when the booking was made.
    
    let bookedHotelAddress: String
    // Address of the hotel that was booked.
    
    let bookedHotelId: Int
    // Unique identifier for the booked hotel.
    
    let bookedHotelName: String
    // Name of the hotel that was booked.
    
    var bookingStatus: BookingStatus?
    // The current status of the booking, which can be optional (may not be set initially).
    
    let bookingTime: String
    // The time when the booking is scheduled to occur.
    
    var customerEmail: String
    // The email address of the customer who made the booking.
    
    var customerId: String
    // Unique identifier of the customer.
    
    var customerName: String
    // Name of the customer who made the booking.
    
    var requests: String?
    // Any special requests made by the customer for the booking (optional field).
    
    var numAdults: Int?
    // The number of adults for the booking (optional, but defaulted to 0 if not provided).
    
    var numChildren: Int?
    // The number of children for the booking (optional, but defaulted to 0 if not provided).

    // `CodingKeys` enum maps JSON keys to the corresponding properties of the struct. This is useful for handling differences
    // in naming conventions between Swift and the JSON data structure.
    enum CodingKeys: String, CodingKey {
        case bookingId = "booking_id"
        case bookedAt = "bookedAt"
        case bookedHotelAddress = "booked_hotel_address"
        case bookedHotelId = "booked_hotel_id"
        case bookedHotelName = "booked_hotel_name"
        case bookingStatus = "booking_status"
        case bookingTime = "booking_time"
        case customerEmail = "customer_email"
        case customerId = "customer_id"
        case customerName = "customer_name"
        case requests = "requests"
        case numAdults = "num_adults"
        case numChildren = "num_children"
    }

    // Custom initializer for decoding from a JSON structure.
    // The initializer uses the `decoder` object to manually decode each field, including optional values,
    // which are defaulted to 0 if missing.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        bookingId = try container.decode(String.self, forKey: .bookingId)
        bookedAt = try container.decode(String.self, forKey: .bookedAt)
        bookedHotelAddress = try container.decode(String.self, forKey: .bookedHotelAddress)
        bookedHotelId = try container.decode(Int.self, forKey: .bookedHotelId)
        bookedHotelName = try container.decode(String.self, forKey: .bookedHotelName)
        bookingStatus = try container.decodeIfPresent(BookingStatus.self, forKey: .bookingStatus)
        bookingTime = try container.decode(String.self, forKey: .bookingTime)
        customerEmail = try container.decode(String.self, forKey: .customerEmail)
        customerId = try container.decode(String.self, forKey: .customerId)
        customerName = try container.decode(String.self, forKey: .customerName)
        requests = try container.decodeIfPresent(String.self, forKey: .requests)
        numAdults = try container.decodeIfPresent(Int.self, forKey: .numAdults) ?? 0
        numChildren = try container.decodeIfPresent(Int.self, forKey: .numChildren) ?? 0
    }

    // Another initializer for manually creating `BookingOrder` instances. It allows
    // initialization with or without the optional values (like `requests`, `numAdults`, and `numChildren`).
    init(bookingId: String, bookedAt: String, bookedHotelAddress: String, bookedHotelId: Int, bookedHotelName: String, bookingStatus: BookingStatus?, bookingTime: String, customerEmail: String, customerId: String, customerName: String, requests: String?, numAdults: Int?, numChildren: Int?) {
        self.bookingId = bookingId
        self.bookedAt = bookedAt
        self.bookedHotelAddress = bookedHotelAddress
        self.bookedHotelId = bookedHotelId
        self.bookedHotelName = bookedHotelName
        self.bookingStatus = bookingStatus
        self.bookingTime = bookingTime
        self.customerEmail = customerEmail
        self.customerId = customerId
        self.customerName = customerName
        self.requests = requests
        self.numAdults = numAdults ?? 0
        self.numChildren = numChildren ?? 0
    }
}

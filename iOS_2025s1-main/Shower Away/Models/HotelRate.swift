import Foundation

struct HotelRate: Identifiable, Decodable {
    let id: String         // rate_id
    let hotelID: String    // hotel_id
    let date: String       // date like "2025/8/23"
    let rate: Double       // price
    let timeSlot: String   // time slot like "13:00-16:00"

    enum CodingKeys: String, CodingKey {
        case id = "rate_id"
        case hotelID = "hotel_id"
        case date = "date"
        case rate = "rate"
        case timeSlot = "time_slot"
    }
}

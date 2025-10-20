import SwiftUI

struct HotelCardView: View {
    let hotel: Hotel
    @State var isSelected: Bool
    
    // Teal color corresponding to HEX #00AE8C
    let tealColor = Color(red: 0.0, green: 174.0/255.0, blue: 140.0/255.0)
    
    // Computed property to strip any existing "$" from the hotel's price
//    private var cleanedPrice: String {
//        hotel.refreshRate.replacingOccurrences(of: "$", with: "")
//    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            ZStack(alignment: .topTrailing) {
                
                ZStack(alignment: .bottomLeading) {
                    
                    if let urlString = hotel.poolImg, let url = URL(string: urlString) {
                            AsyncImage(url: url) { image in
                                image.resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                Color.gray.opacity(0.3)
                            }
                            .frame(height: 162)
                            .cornerRadius(1)
                            .clipped()
                        } else {
                            Color.gray.opacity(0.2)
                            .frame(height: 162)
                            .cornerRadius(1)
                            .clipped()
                        }
                    
                }
                // "Swim Freely" badge overlay (moved down a bit)
                .overlay(
                    Text("Swim Freely")
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color.black)
                        .cornerRadius(8)
                        .padding(.top, 22)
                        .padding(.leading, 10),
                    alignment: .topLeading
                )
            
            }
            
            HStack{
                Text(hotel.hotelName)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundColor(.black)
                    .padding(.leading, 10)
                    .padding(.top, 5)
                Spacer()
                HStack(spacing: 2) {
                            Text(String(format: "%.0f", hotel.stars))
                                .foregroundColor(Color.black)

                            Image(systemName: "star.fill")
                                .foregroundColor(Color.black)
                        }
            }
            
            
            Text(hotel.hotelLocation)
                .font(.system(size: 14))
                .foregroundColor(.gray)
                .padding(.leading, 10)
            
            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 5) {
                        Image(systemName: "checkmark.circle")
                            .foregroundColor(tealColor)
                            .imageScale(.small)
                        Text("Free Cancellation")
                            .font(.system(size: 12))
                            .foregroundColor(tealColor)
                    }
                    HStack(spacing: 5) {
                        Image(systemName: "creditcard")
                            .foregroundColor(tealColor)
                            .imageScale(.small)
                        Text("Pay at Hotel")
                            .font(.system(size: 12))
                            .foregroundColor(tealColor)
                    }
                }
                .padding(.leading, 15)
                .padding(.bottom, 20)
                
                Spacer()
                
                // Updated price display: stripping any extra "$" and prepending one
                Text("$" + String(format: "%.2f", hotel.refreshRate))
                    .font(.system(size: 22, weight: .bold))
                    .foregroundColor(.black)
                    .padding([.trailing, .bottom], 20)
            }
        }
        .frame(width: 320, height: 250)
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: isSelected ? tealColor.opacity(0.7) : Color.clear,
                radius: 10, x: 0, y: 0)
        .shadow(radius: 5)
    }
}

#Preview {
    HotelCardView(
        hotel: Hotel(
            hotelName: "Lüm Hotel Inglewood",
            hotelDescription: "Situated along Century Boulevard, just minutes from Los Angeles International Airport, Lüm Hotel Inglewood offers travelers a comfortable and convenient stay in a lively, bustling neighborhood. Your room includes a desk and free wifi. Your stay includes the use of the hotel's swimming pool.",
            hotelArea: "Los Angeles",
            hotelID: "LAX001",
            hotelLatitude: 33.9452,
            hotelLocation: "3900 West Century Boulevard, Inglewood, CA 90303, USA",
            hotelLongitude: -118.34214,
            rackRate: 500,
            discount: "80%",
            fees: 17.11,
            refreshRate: 109,
            stars: 4,
            website: "https://www.lumhotel.com/",
            googleMapsLink: "https://maps.app.goo.gl/o12rRHZiMkrZSy3D8",
            guests: 2,
            bedroomImg:"https://www.refresh.app/ws/media-library/7dea26e411a27be5724ad5030ca758c3/lax001-bed.jpg",
            deskImg: "https://www.refresh.app/ws/media-library/60e7ff0db77cbbd54c799b2ad6eb98ac/lax001-desk.jpg",
            showerImg: "https://www.refresh.app/ws/media-library/4b05e7f9582d0a55890d86b55a73426a/lax001-shower.jpg",
            poolImg: "https://www.refresh.app/ws/media-library/1f7f1cf4d9938946937d5c00f06e6efe/lax001-pool.jpg"
            
            // Example: if data comes with a "$", it will be stripped
//            showerRoomAvailability: true,
//            showerRoomDescription: "A luxurious shower room with all amenities",
//            showerRoomPicture: "https://showeraway.com/ws/media-library/77edc57d638846979852920c1582eaba/bondi---hotel-ravesis.webp",
//            showerRoomType: "Deluxe"
        ),
        isSelected: true
    )
}

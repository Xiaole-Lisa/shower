//
//  BookingConfirmationSheet.swift
//  Shower Away
//
//  Created by 李靖 on 1/9/2024.
//
import SwiftUI

struct BookingConfirmationSheet: View {
    let hotel: Hotel
    let selectedDate: Date
    let selectedCheckInTime: String
    let numberOfAdults: Int
    let numberOfChildren: Int
    let rate: HotelRate?
    let fee: HotelFee?
    var onConfirmBooking: () -> Void  // Closure for handling booking confirmation

    @Environment(\.colorScheme) var colorScheme
    @State var isBookingConfirmed: Bool

    private var accentColor: Color {
        Color(red: 0.0, green: 0.6824, blue: 0.5451)
    }

    var displayRate: Double {
        // rate?.rate ?? hotel.refreshRate
        rate?.rate ?? 999
    }
    
    var displayFee: Double {
        // rate?.fee ?? hotel.fees
        fee?.fee ?? 999
    }

    var body: some View {
        
        VStack(alignment: .leading, spacing: 10) {
            //Spacer().frame(height: 20)
            
            if isBookingConfirmed {
                // Show booking summary when booking is confirmed
                VStack(alignment: .leading, spacing: 10) {
                    
                    AsyncImage(url: URL(string: hotel.bedroomImg ?? "")) { phase in
                                            switch phase {
                                            case .empty:
                                                Color.gray.opacity(0.3)
                                                    .frame(height: 162)
                                                    .overlay(ProgressView())
                                            case .success(let image):
                                                image
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fill)
//                                                    .frame(maxWidth: .infinity)
//                                                    .frame(height: 200)
//                                                    .padding(.top, 10)
//                                                    .scaledToFill()
                                                    .frame(height: 162)
                                                    .clipped()
                                            case .failure:
                                                Color.gray.opacity(0.3)
                                                    .frame(height: 162)
                                                    .overlay(Image(systemName: "photo").font(.largeTitle))
                                            @unknown default:
                                                EmptyView()
                                            }
                                        }
                                        .padding(.horizontal, 0)
                                        .padding(.top, 0)

//                    AsyncImage(url: URL(string: hotel.showerRoomPicture)) { image in
//                        image
//                            .resizable()
//                            .scaledToFit()
//                    } placeholder: {
//                        Color.gray.opacity(0.3)
//                    }
//                    .cornerRadius(15)
//                    .padding()
                    
//                    Color.gray.opacity(0.3)
//                    .frame(height: 162)
//                    .cornerRadius(1)
//                    .clipped()

                    Text(hotel.hotelName)
                        .font(.title2)
                        .bold()
                        .padding(.horizontal)

                    Text(hotel.hotelLocation)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.horizontal)
                    
                    // Booking details
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("Date:")
                                .bold()
                            Spacer()
                            Text(formattedDateNoTime(date: selectedDate))
                        }
                        HStack {
                            Text("Time:")
                                .bold()
                            Spacer()
                            Text(selectedCheckInTime)
                        }
                        HStack {
                            Text("Guests:")
                                .bold()
                            Spacer()
                            Text("\(numberOfAdults) Adults, \(numberOfChildren) Children")
                        }
                        HStack {
                            Text("Base Price:")
                                .bold()
                            Spacer()
                            Text("$" + String(format: "%.1f", displayRate))
                        }
                        HStack {
                            Text("Taxes:")
                                .bold()
                            Spacer()
                            Text("$" + String(format: "%.1f", displayFee))
                        }
                        HStack {
                            Text("Total Price:")
                                .bold()
                            Spacer()
                            Text("$" + String(format: "%.1f", displayRate + displayFee))
                        }
                    }
                    .padding(.horizontal)
                    
                    HStack() {
                        Spacer()
                        Image(systemName: "checkmark.seal.fill")
                            .foregroundColor(Color.primary)
                        Text("Booking Requested!")
                            .font(.title)
                            .bold()
                            .foregroundColor(Color.primary)
                        Spacer()
                    }
                    .padding(.vertical, 8)
                    
                    // Add Google Maps Link
                    HStack {
                        Spacer()
                        Link(destination: URL(string: hotel.googleMapsLink)!) {
                            HStack {
                                Image(systemName: "map.fill")
                                    .foregroundColor(.blue)
                                Text("View on Google Maps")
                                    .foregroundColor(.blue)
                            }
                            .padding(.vertical, 8)
                            .padding(.horizontal, 12)
                            .background(Color.blue.opacity(0.1))
                            .cornerRadius(10)
                        }
                        Spacer()
                    }
                    .padding(.horizontal)
                    .padding(.bottom, 8)
                    
                }
                .padding()
            } else {
                
                // Booking confirmation prompt with image
                                AsyncImage(url: URL(string: hotel.bedroomImg ?? "")) { phase in
                                    switch phase {
                                    case .empty:
                                        Color.gray.opacity(0.3)
                                            .frame(height: 162)
                                            .overlay(ProgressView())
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .aspectRatio(contentMode: .fill)
//                                            .frame(maxWidth: .infinity)
//                                            .frame(height: 200)
//                                            .padding(.top, 10)
//                                            .scaledToFill()
                                            .frame(height: 162)
                                            .clipped()
//                                            .cornerRadius(10)
                                    case .failure:
                                        Color.gray.opacity(0.3)
                                            .frame(height: 162)
                                            .overlay(Image(systemName: "photo").font(.largeTitle))
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                                .padding(.horizontal, 0)
                                .padding(.top,0)
                
                // Show booking confirmation prompt
//                AsyncImage(url: URL(string: hotel.showerRoomPicture)) { image in
//                    image
//                        .resizable()
//                        .scaledToFit()
//                } placeholder: {
//                    Color.gray.opacity(0.3)
//                }
//                .cornerRadius(15)
//                .padding()
                
//                Color.gray.opacity(0.3)
//                .frame(height: 162)
//                .cornerRadius(1)
//                .clipped()

                VStack(alignment: .leading, spacing: 10) {
                    Text(hotel.hotelName)
                        .font(.title2)
                        .bold()
                    
                    Text(hotel.hotelLocation)
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                
                // Booking details
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Date:")
                            .bold()
                        Spacer()
                        Text(formattedDateNoTime(date: selectedDate))
                    }
                    HStack {
                        Text("Time:")
                            .bold()
                        Spacer()
                        Text(selectedCheckInTime)
                    }
                    HStack {
                        Text("Guests:")
                            .bold()
                        Spacer()
                        Text("\(numberOfAdults) Adults, \(numberOfChildren) Children")
                    }
                    HStack {
                        Text("Base Price:")
                        Spacer()
                        Text("$" + String(format: "%.1f", displayRate))
                    }
                    HStack {
                        Text("Taxes:")
                        Spacer()
                        Text("$" + String(format: "%.1f", displayFee))
                    }
                    HStack {
                        Text("Total Price:")
                            .bold()
                        Spacer()
                        Text("$" + String(format: "%.1f", displayRate + displayFee))
                    }
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Confirm button
                Button(action: {
                    onConfirmBooking()  // Execute the closure when booking is confirmed
                    isBookingConfirmed = true  // Update the state to show booking summary
                }) {
                    Text("Request Booking")
                        .font(.headline)
                        .foregroundColor(colorScheme == .dark ? .black : .white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.primary)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
        }
        .presentationDetents([.height(450), .large])
        .presentationDragIndicator(.visible)
    }
    
    func formattedDateNoTime(date: Date) -> String {
        let formatter = DateFormatter()
//        formatter.dateStyle = .medium
//        formatter.timeStyle = .none
        formatter.dateFormat = "MMM d yyyy"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: date)
    }
}


// Sample Preview with mock data
#Preview {
    BookingConfirmationSheet(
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
        ),
        selectedDate: Date(),
        selectedCheckInTime: "2:00 PM - 3:00 PM",
        numberOfAdults: 2,
        numberOfChildren: 1,
        rate: nil,
        fee: nil,
        onConfirmBooking: {
            // Mock action for preview
            print("Booking confirmed")
        }, isBookingConfirmed: false
    )
}

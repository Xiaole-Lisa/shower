//
//  BookingCardView.swift
//  Shower Away
//
//  Created by 李靖 on 1/10/2024.
//
import SwiftUI

// BookingCardView
struct BookingCardView: View {
    @ObservedObject var viewModel: BookingListViewModel
    let booking: BookingOrder
    @State private var showDeleteAlert = false
    @State private var showCancelAlert = false  // State to track alert presentation
    
    // Helper methods to determine background and foreground color based on status
    private func statusBackgroundColor(status: BookingStatus?) -> Color {
        switch status {
        case .requested:
            return Color.blue.opacity(0.1)
        case .confirmed:
            return Color.green.opacity(0.1)
        case .cancelled:
            return Color.gray.opacity(0.1)
        case .complete:
            return Color.purple.opacity(0.1)
        default:
            return Color.blue.opacity(0.1)
        }
    }

    private func statusForegroundColor(status: BookingStatus?) -> Color {
        switch status {
        case .requested:
            return Color.blue
        case .confirmed:
            return Color.green
        case .cancelled:
            return Color.gray
        case .complete:
            return Color.purple
        default:
            return Color.blue
        }
    }


    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Hotel Name and Delete Button
            HStack {
                Text(booking.bookedHotelName)
                    .font(.headline)
                    .bold()
                    .foregroundColor(.primary)
                
                Spacer()
                
                // Booking Status Display
                Text(booking.bookingStatus?.rawValue.capitalized ?? "Unknown Status")
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    .padding(5)
                    .background(statusBackgroundColor(status: booking.bookingStatus))
                    .cornerRadius(5)
                    .foregroundColor(statusForegroundColor(status: booking.bookingStatus))
                
                
                // Delete Button
                if booking.bookingStatus == .cancelled || booking.bookingStatus == .complete {
                    Text("|")
                    Button(action: {
                        showDeleteAlert = true
                    }) {
                        Image(systemName: "trash")
                            .font(.system(size: 16))
                            .foregroundColor(.primary)
                    }
                    .alert(isPresented: $showDeleteAlert) {
                        Alert(
                            title: Text("Delete Order"),
                            message: Text("Are you sure you want to delete this order? This action cannot be undone."),
                            primaryButton: .destructive(Text("Confirm")) {
                                Task {
                                    await viewModel.deleteOrder(booking.bookingId)
                                }
                            },
                            secondaryButton: .cancel(Text("Return"))
                        )
                    }
                }
            }
            
            Divider()
            
            // Hotel Address
            HStack(alignment: .top) {
                Image(systemName: "mappin.and.ellipse")
                    .foregroundColor(.secondary)
                Text("Address: ")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                + Text(booking.bookedHotelAddress)
                    .font(.subheadline)
                    .foregroundColor(.primary)
            }

            // Booking Time
            HStack {
                Image(systemName: "calendar")
                    .foregroundColor(.secondary)
                Text("Booked At: ")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                + Text(booking.bookedAt)
                    .font(.subheadline)
                    .foregroundColor(.primary)
            }

            // Check-in Time
            HStack {
                Image(systemName: "clock")
                    .foregroundColor(.secondary)
                Text("Check In Time: ")
                    .font(.subheadline)
                    .fontWeight(.bold)
                    .foregroundColor(.primary)
                + Text(booking.bookingTime)
                    .font(.subheadline)
                    .foregroundColor(.primary)
            }


            // Cancel Button (Only for Requested Status)
            HStack {
                Spacer()
                
                if booking.bookingStatus == .requested {
                    Button(action: {
                        showCancelAlert = true
                    }) {
                        HStack {
                            Image("Refresh_Appicon")
                                .resizable()
                                .frame(width: 20, height: 20)
                                .cornerRadius(10)
                            Text("Cancel Reservation")
                                .font(.footnote)
                        }
                        .foregroundColor(.blue)
                        .padding(8)
                        .background(Color(.systemGray5)) // Adjusted to be more visible in dark mode
                        .cornerRadius(10)
                    }
                    .alert(isPresented: $showCancelAlert) {
                        Alert(
                            title: Text("Cancel Reservation"),
                            message: Text("Are you sure you want to cancel this reservation?"),
                            primaryButton: .destructive(Text("Confirm")) {
                                Task {
                                    await viewModel.cancelOrder(booking.bookingId)
                                }
                            },
                            secondaryButton: .cancel(Text("Return"))
                        )
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 5)  // Adding shadow for better card elevation
    }
}

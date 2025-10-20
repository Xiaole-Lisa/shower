//
//  BookingListView.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//
import SwiftUI

// BookingListView
struct BookingListView: View {
    @ObservedObject var viewModel: BookingListViewModel = BookingListViewModel()
    @EnvironmentObject var bookingManager: BookingManager
    @State private var selectedTab: BookingStatus = .requested
    @State private var hasLoadedOnce: Bool = false  // Tracks whether data has loaded once
    @State private var isLoading: Bool = false  // Tracks if data is currently loading

    var body: some View {
        VStack {
            // Top Tabs
            GeometryReader { geometry in
                HStack(spacing: 0) {
                    TabButton(title: "Requested", icon: "building.2.fill", isSelected: selectedTab == .requested) {
                        selectedTab = .requested
                        viewModel.updateTabSelection(to: .requested)
                    }
                    .frame(width: geometry.size.width / 4)
                    
                    TabButton(title: "Confirmed", icon: "airplane", isSelected: selectedTab == .confirmed) {
                        selectedTab = .confirmed
                        viewModel.updateTabSelection(to: .confirmed)
                    }
                    .frame(width: geometry.size.width / 4)
                    
                    TabButton(title: "Cancelled", icon: "xmark.circle", isSelected: selectedTab == .cancelled) {
                        selectedTab = .cancelled
                        viewModel.updateTabSelection(to: .cancelled)
                    }
                    .frame(width: geometry.size.width / 4)
                    
                    TabButton(title: "Completed", icon: "checkmark.circle", isSelected: selectedTab == .complete) {
                        selectedTab = .complete
                        viewModel.updateTabSelection(to: .complete)
                    }
                    .frame(width: geometry.size.width / 4)
                }
            }
            .frame(height: 50)
            .padding(.bottom)
            .padding(.top)
                
            // Booking List or Loading Indicator
            if isLoading {
                // Display a loading indicator while data is being fetched
                VStack {
                    Spacer()
                    ProgressView("Loading...")
                        .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                        .font(.headline)
                    Spacer()
                }
            } else {
                ScrollView {
                    VStack(spacing: 15) {
                        ForEach(viewModel.filteredOrders) { booking in
                            BookingCardView(viewModel: viewModel, booking: booking) // Pass viewModel
                        }
                    }
                    .padding()
                }
                .refreshable {
                    await refreshData()
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            if !hasLoadedOnce || bookingManager.shouldRefreshBookingList {
                isLoading = true
                Task {
                    await viewModel.fetchOrders()
                    isLoading = false
                    hasLoadedOnce = true
                    bookingManager.shouldRefreshBookingList = false  // 重置刷新标志
                }
            }
        }
    }

    private func refreshData() async {
        await viewModel.fetchOrders()
    }
}

// TabButton
struct TabButton: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        VStack {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(isSelected ? Color(red: 0.639, green: 0.561, blue: 0.219) : .gray)
            Text(title)
                .font(.footnote)
                .foregroundColor(isSelected ? Color(red: 0.639, green: 0.561, blue: 0.219) : .gray)
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 10)
        .background(isSelected ? Color(.systemGray6) : Color.clear)
        .cornerRadius(10)
        .onTapGesture {
            action()
        }
    }
}

// PreviewProvider
struct BookingListView_Previews: PreviewProvider {
    static var previews: some View {
        let viewModel = BookingListViewModel()
        viewModel.allOrders = [
            BookingOrder(
                bookingId: "1",
                bookedAt: "2023/07/10 16:04",
                bookedHotelAddress: "13 South Steyne, Manly NSW 2095",
                bookedHotelId: 101,
                bookedHotelName: "The Sebel Manly Beach",
                bookingStatus: .requested,
                bookingTime: "2pm - 3pm",
                customerEmail: "customer@example.com",
                customerId: "C001",
                customerName: "John Doe",
                requests: nil,
                numAdults: 2,
                numChildren: 1
            ),
            BookingOrder(
                bookingId: "2",
                bookedAt: "2023/07/10 16:04",
                bookedHotelAddress: "13 South Steyne, Manly NSW 2095",
                bookedHotelId: 102,
                bookedHotelName: "Hotel Ravesis",
                bookingStatus: .cancelled,
                bookingTime: "2pm - 3pm",
                customerEmail: "customer@example.com",
                customerId: "C002",
                customerName: "Jane Doe",
                requests: nil,
                numAdults: 1,
                numChildren: 0
            )
        ]
        
        return BookingListView(viewModel: viewModel)
    }
}

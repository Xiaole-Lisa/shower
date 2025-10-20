//
//  BookingOrderViewModel.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import Amplify
import Foundation

class BookingListViewModel: ObservableObject {
    @Published var allOrders: [BookingOrder] = []
    @Published var filteredOrders: [BookingOrder] = []
    @Published var currentStatus: BookingStatus = .requested

    // Fetch orders based on the current user's ID
    func fetchOrders() async {
        do {
            let userAttributes = try await Amplify.Auth.fetchUserAttributes()
            guard let userId = userAttributes.first(where: { $0.key == .sub })?.value else {
                print("User ID not found")
                return
            }
            
            let request = RESTRequest(apiName: "getUserOrders", path: "/getUserOrders/\(userId)")
            let data = try await Amplify.API.get(request: request)
            let decodedOrders = try JSONDecoder().decode([BookingOrder].self, from: data)
            
            DispatchQueue.main.async {
                self.allOrders = decodedOrders
                self.updateTabSelection(to: self.currentStatus)
            }
        } catch let error as APIError {
            print("Failed due to API error: ", error)
        } catch {
            print("Unexpected error: \(error)")
        }
    }

    // Update the filtered orders based on the selected tab
    func updateTabSelection(to status: BookingStatus) {
        DispatchQueue.main.async {
            self.currentStatus = status
            self.filteredOrders = self.allOrders.filter { $0.bookingStatus == status }
        }
    }

    // Cancel an order by updating its status to 'cancelled'
    func cancelOrder(_ bookingId: String) async {
        let request = RESTRequest(apiName: "cancelOrder", path: "/cancelOrder/\(bookingId)")
        do {
            let result = try await Amplify.API.post(request: request)
            let responseString = String(decoding: result, as: UTF8.self)
            print("Order cancellation successful: \(responseString)")
            
            DispatchQueue.main.async {
                if let index = self.allOrders.firstIndex(where: { $0.bookingId == bookingId }) {
                    self.allOrders[index].bookingStatus = .cancelled
                    self.updateTabSelection(to: self.currentStatus)  // Refresh the filtered list
                }
            }
        } catch let error as APIError {
            print("Failed to cancel order: \(error)")
        } catch {
            print("Unexpected error: \(error)")
        }
    }
    
    // Delete an order by calling the deleteOrder API
    func deleteOrder(_ bookingId: String) async {
        // Confirm user is signed in
        let session = try? await Amplify.Auth.fetchAuthSession()
        print("isSignedIn:", session?.isSignedIn ?? false)

        // Build the request
        let request = RESTRequest(apiName: "deleteBookingOrder",
                                  path: "/deleteBookingOrder/\(bookingId)")

        do {
            _ = try await Amplify.API.delete(request: request)
            await MainActor.run {
                allOrders.removeAll { $0.bookingId == bookingId }
                updateTabSelection(to: currentStatus)
            }
        } catch {
            print("deleteOrder error:", error)
        }
    }
}

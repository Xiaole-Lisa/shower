//
//  HotelFeeViewModel.swift
//  Shower Away
//
//  Created by 550w on 28/4/2025.
//

import Amplify
import Foundation

class HotelFeeViewModel: ObservableObject {
    @Published var fees: [HotelFee] = []

    func fetchFees(for hotelID: String) async {
        let request = RESTRequest(apiName: "getHotelFees", path: "/getHotelFees/\(hotelID)")
        do {
            let data = try await Amplify.API.get(request: request)
            let decodedFees = try JSONDecoder().decode([HotelFee].self, from: data)
            DispatchQueue.main.async {
                self.fees = decodedFees
            }
        } catch {
            print("Error fetching rates: \(error)")
        }
    }
}

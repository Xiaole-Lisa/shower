//
//  HotelViewModel.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import Amplify
import Foundation

class HotelViewModel: ObservableObject {
    // `ObservableObject` allows this class to notify its subscribers when properties marked with `@Published` change.
    
    @Published var hotels: [Hotel] = []
    // `@Published` allows SwiftUI views to automatically update when the `hotels` array changes.
    
    private var isDataFetched: Bool = false
    // `isDataFetched` is a private flag to prevent multiple data fetches. Once the data is fetched, this becomes true.

    func fetchHotels() async {
        // This method fetches hotel data asynchronously. It's marked as `async`, allowing it to run without blocking the main thread.
        
        guard !isDataFetched else { return }
        // If the data has already been fetched (`isDataFetched == true`), exit the method early to avoid redundant network requests.
        
        let request = RESTRequest(apiName: "getAllHotels", path: "/getAllHotels")
        // Creating a REST request using Amplify's API. The `apiName` refers to the API configuration, and the `path` is the endpoint.

        do {
            let data = try await Amplify.API.get(request: request)
            // This sends a GET request to the specified path and waits for the result asynchronously. `try` is used to catch potential errors.

            // Debug output: print the raw data as a string
            if let jsonString = String(data: data, encoding: .utf8) {
                // Convert the raw binary data into a UTF-8 string for easier inspection in the debug console.
                print("Raw JSON data: \(jsonString)")
            } else {
                // If the data cannot be converted to a string (possibly due to encoding issues), print an error message.
                print("Failed to convert data to string")
            }

            let decodedHotels = try JSONDecoder().decode([Hotel].self, from: data)
            // Decoding the raw JSON data into an array of `Hotel` objects using Swift's `JSONDecoder`.
            // The `Hotel` struct conforms to `Decodable`, allowing it to be decoded from JSON.

            DispatchQueue.main.async {
                // Switch to the main thread to update the UI. Any updates to `@Published` properties should occur on the main thread.
                self.hotels = decodedHotels
                self.isDataFetched = true
                // Mark `isDataFetched` as true to prevent future duplicate fetches.
                print("Decoded Hotels: \(self.hotels)")
                // Print the decoded hotels array for debugging.
            }
        } catch let error as APIError {
            // Handle errors specific to Amplify's API interaction.
            print("Failed due to API error: ", error)
        } catch {
            // Handle any other unexpected errors during the fetch or decode process.
            print("Unexpected error: \(error)")
        }
    }
}

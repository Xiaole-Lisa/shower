import Amplify
import Foundation

class HotelRateViewModel: ObservableObject {
    @Published var rates: [HotelRate] = []

    func fetchRates(for hotelID: String) async {
        let request = RESTRequest(apiName: "getHotelRates", path: "/getHotelRates/\(hotelID)")
        do {
            let data = try await Amplify.API.get(request: request)
            let decodedRates = try JSONDecoder().decode([HotelRate].self, from: data)
            DispatchQueue.main.async {
                self.rates = decodedRates
            }
        } catch {
            print("Error fetching rates: \(error)")
        }
    }
}

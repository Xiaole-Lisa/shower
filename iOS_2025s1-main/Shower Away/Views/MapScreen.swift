import SwiftUI
import MapKit

struct MapScreen: View {
    @Environment(\.colorScheme) var colorScheme
    @StateObject private var hotelViewModel = HotelViewModel()
    
    let tealColor = Color(red: 0.0, green: 174.0/255.0, blue: 140.0/255.0)
    
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 34.0522, longitude: -118.2437), // Los Angeles, CA
            span: MKCoordinateSpan(latitudeDelta: 0.3, longitudeDelta: 0.3)
        )
    
    @State private var mapType: MKMapType = .standard
    @State private var selectedHotelID: String? = nil
    @State private var isCardExpanded: Bool = true  // Track if the card list is expanded

    @State private var selectedLocation = 0
    @State private var filteredHotels: [Hotel] = []

    let locations = [
        ("Los Angeles", CLLocationCoordinate2D(latitude: 34.0522, longitude: -118.2437)),
        ("San Francisco (Future)", CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194)),
        ("Phoenix (Future)", CLLocationCoordinate2D(latitude: 33.4484, longitude: -112.0740)),
        ("Austin (Future)", CLLocationCoordinate2D(latitude: 30.2672, longitude: -97.7431))
    ]

    private var shouldShowIndividualTags: Bool {
        region.span.latitudeDelta < 0.1 && region.span.longitudeDelta < 0.1
    }
    
    // Determines when to show a single aggregated tag
    private var shouldShowAggregatedTag: Bool {
        region.span.latitudeDelta >= 0.9 || region.span.longitudeDelta >= 0.9
    }
    
    var body: some View {
        NavigationView {
            ZStack(alignment: .topTrailing) {
                Color(UIColor.secondarySystemBackground).ignoresSafeArea()
                
                // The sort hotels using showerRoomAvailability function has been deleted
                let sortedHotels = hotelViewModel.hotels
                
                // MARK: - Map with annotations
                Map(coordinateRegion: $region, showsUserLocation: true, annotationItems: sortedHotels) { hotel in
                    MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: hotel.hotelLatitude, longitude: hotel.hotelLongitude)) {
                        VStack(spacing: 4) {
                            Text(String(format: "$%.0f", hotel.refreshRate))
                                .font(.headline)
                                .foregroundColor(colorScheme == .dark ? .black : .white)
                                .padding(8)
                                .background(Color.primary)
                                .cornerRadius(8)
                            
                            Image(systemName: "arrowtriangle.down.fill")
                                .font(.caption)
                                .foregroundColor(Color.primary)
                                .offset(y: -5)
                        }
                        .onTapGesture {
                            selectedHotelID = hotel.hotelID
                            isCardExpanded = true
                            scrollToHotel(hotel: hotel)
                        }
                    }
                }
                .mapStyle(mapType == .standard ? .standard : .hybrid)
                .edgesIgnoringSafeArea([.top, .leading, .trailing])
                
                // MARK: (Hard Coded Zoom-in Annotation display)
//                Map(coordinateRegion: $region, showsUserLocation: true, annotationItems: sortedHotels) { hotel in
//                   MapAnnotation(coordinate: CLLocationCoordinate2D(latitude: hotel.hotelLatitude, longitude: hotel.hotelLongitude)) {
//                       VStack {
//                           if shouldShowAggregatedTag {
//                               // Render a single aggregated tag for all hotels in the area
//                               if hotel.hotelID == 9 {
//                                   Text("\(sortedHotels.count) Hotels in this area \n From 35")
//                                       .font(.system(size: 16, weight: .semibold))
//                                       .multilineTextAlignment(.center)
//                                       .padding(.horizontal, 5)
//                                       .padding(.vertical, 10)
//                                       .background(Color(red: 0.42, green: 0.42, blue: 0.72))
//                                       .foregroundColor(.white)
//                                       .cornerRadius(20)
//                                       .shadow(color: Color.black.opacity(0.25), radius: 7, x: 0, y: 3)
//                                       .onTapGesture {
//                                           // Zoom into the region when the aggregated tag is clicked
//                                           withAnimation(.easeInOut) {
//                                               region.span = MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
//                                               region.center = CLLocationCoordinate2D(latitude: hotel.hotelLatitude, longitude: hotel.hotelLongitude)
//                                           }
//                                       }
//                               }
//                           } else if shouldShowIndividualTags {
//                               // Render individual hotel tags
//                               Text("\(hotel.refreshRate)")
//                                   .padding(5)
//                                   .background(
//                                       selectedHotelID == hotel.hotelID
//                                           ? (hotel.showerRoomAvailability ? Color(red: 0.0, green: 0.5, blue: 0.2) : Color(red: 0.4, green: 0.4, blue: 0.4))
//                                           : (hotel.showerRoomAvailability ? Color(red: 0.271, green: 0.839, blue: 0.655) : Color(red: 0.7, green: 0.7, blue: 0.7))
//                                   )
//                                   .foregroundColor(.white)
//                                   .cornerRadius(10)
//                                   .onTapGesture {
//                                       selectedHotelID = hotel.hotelID
//                                       isCardExpanded = true  // Expand the card list when a hotel is selected
//                                       scrollToHotel(hotel: hotel)
//                                   }
//                           } else {
//                               // Render aggregated information for certain hotel IDs
//                               if hotel.hotelID == 9 || hotel.hotelID == 2 || hotel.hotelID == 6 {
//                                   Text("3 Hotels in this area \n From \(hotel.hotelPrice)")
//                                       .font(.system(size: 16, weight: .semibold))
//                                       .multilineTextAlignment(.center)
//                                       .padding(.horizontal, 5)
//                                       .padding(.vertical, 10)
//                                       .background(Color(red: 0.42, green: 0.42, blue: 0.72))
//                                       .foregroundColor(.white)
//                                       .cornerRadius(20)
//                                       .shadow(color: Color.black.opacity(0.25), radius: 7, x: 0, y: 3)
//                                       .onTapGesture {
//                                           withAnimation(.easeInOut) {
//                                               region.span = MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
//                                               region.center = CLLocationCoordinate2D(latitude: hotel.hotelLatitude, longitude: hotel.hotelLongitude)
//                                           }
//                                       }
//                               } else {
//                                   // Minimal representation for gray tags
//                                   Text("")
//                                       .padding(1)
//                                       .background(Color.clear)
//                                       .foregroundColor(.clear)
//                               }
//                           }
//                       }
//                   }
//                }
//                .mapStyle(mapType == .standard ? .standard : .hybrid)
//                .edgesIgnoringSafeArea([.top, .leading, .trailing])
                
                // MARK: - Top Right Controls (Map/Satellite buttons and Location Picker)
                VStack(alignment: .trailing, spacing: 10) {
                    HStack(spacing: 10) {
                        Button(action: {
                            mapType = .standard
                        }) {
                            HStack {
                                Image(systemName: "map.fill")
                                Text("Map")
                            }
                            .padding(5)
                            .background(mapType == .standard ? Color.black : Color(UIColor.secondarySystemBackground))
                            .foregroundColor(mapType == .standard ? .white : .primary)
                            .cornerRadius(10)
                            .shadow(radius: 5)
                        }
                        
                        Button(action: {
                            mapType = .satellite
                        }) {
                            HStack {
                                Image(systemName: "map")
                                Text("Satellite")
                            }
                            .padding(5)
                            .background(mapType == .satellite ? Color.black : Color(UIColor.secondarySystemBackground))
                            .foregroundColor(mapType == .satellite ? .white : .primary)
                            .cornerRadius(10)
                            .shadow(radius: 5)
                        }
                    }
                    .padding(.top, 50)
                    .padding(.trailing, 10)
                    
                    Picker("Select Location", selection: $selectedLocation) {
                        ForEach(0..<locations.count) { index in
                            Text(self.locations[index].0)
                                .foregroundColor(Color(red: 1.0, green: 170/255.0, blue: 187/255.0))
                                .tag(index)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    .frame(width: 160, height: 20)
                    .padding(8)
                    .background(Color(UIColor.secondarySystemBackground))
                    .cornerRadius(10)
                    .shadow(radius: 5)
                    .onChange(of: selectedLocation) { newValue in
                        withAnimation(.easeInOut(duration: 1)) {
                            region.center = locations[newValue].1
                        }
                        filterHotels()
                        adjustRegionToFitHotels()
                    }
                    .padding(.trailing, 10)
                }
                
                // MARK: - Top Left Icon
                HStack {
                    Image("Refresh_Appicon")
                        .resizable()
                        .frame(width: 50, height: 50)
                        .cornerRadius(10)
                        .shadow(radius: 5)
                    
                    Spacer()
                }
                .padding(.leading, 10)
                .padding(.top, 50)
                
                // MARK: - Bottom Card List
                VStack {
                    Spacer()

                    VStack(spacing: 5) {
                        Button(action: {
                            withAnimation {
                                isCardExpanded.toggle()  // Toggle the card's expansion
                            }
                        }) {
                            Image(systemName: isCardExpanded ? "chevron.compact.down" : "chevron.compact.up")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.gray)
                                .padding()
                        }
                        
                        if isCardExpanded {
                            ScrollViewReader { proxy in
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: 5) {
                                        ForEach(filteredHotels) { hotel in
                                            NavigationLink(destination: HotelDetailsView(hotel: hotel)) {
                                                HotelCardView(hotel: hotel, isSelected: hotel.hotelID == selectedHotelID)
                                                    .frame(width: 320)
                                                    .cornerRadius(10)
                                                    .padding(.leading, 10)
                                                    .id(hotel.hotelID)
                                            }
                                        }
                                    }
                                    .scrollTargetLayout()
                                    .onChange(of: selectedHotelID) { _ in
                                        if let selectedHotelID = selectedHotelID {
                                            withAnimation {
                                                proxy.scrollTo(selectedHotelID, anchor: .center)
                                            }
                                        }
                                    }
                                }
                                .scrollTargetBehavior(.viewAligned)
                                .gesture(
                                    DragGesture(minimumDistance: 20)
                                        .onEnded { value in
                                            if value.translation.height > 0 {
                                                withAnimation {
                                                    isCardExpanded = false  // Collapse the card on downward swipe
                                                }
                                            }
                                        }
                                )
                            }
                        }
                    }
                    .padding(.bottom, 20)
                }
            }
            .onAppear {
                Task {
                    await hotelViewModel.fetchHotels()
                    filterHotels()
                    adjustRegionToFitHotels()
                }
            }
        }
    }
    
    // MARK: - Additional Functions
    
    func scrollToHotel(hotel: Hotel) {
        if let index = hotelViewModel.hotels.firstIndex(where: { $0.hotelID == hotel.hotelID }) {
            withAnimation {
                let selectedHotel = hotelViewModel.hotels.remove(at: index)
                hotelViewModel.hotels.insert(selectedHotel, at: 0)
            }
        }
    }

    func showUnavailabilityMessage() {
        print("This hotel is currently not available for reservation.")
    }

    func filterHotels() {
        let areaName = locations[selectedLocation].0
        filteredHotels = hotelViewModel.hotels.filter { $0.hotelArea == areaName }
    }
    
    func adjustRegionToFitHotels() {
        let hotels = filteredHotels
        guard !hotels.isEmpty else { return }
        
        let latitudes = hotels.map { $0.hotelLatitude }
        let longitudes = hotels.map { $0.hotelLongitude }

        let minLat = latitudes.min() ?? 0
        let maxLat = latitudes.max() ?? 0
        let minLon = longitudes.min() ?? 0
        let maxLon = longitudes.max() ?? 0
        
        let centerLat = (minLat + maxLat) / 2
        let centerLon = (minLon + maxLon) / 2
        
        let rawSpanLat = (maxLat - minLat)
        let rawSpanLon = (maxLon - minLon)
        
        // Move the center point up and expand the span, to prevent obscuring by UI elements
        let adjustedCenter = CLLocationCoordinate2D(
            latitude: centerLat - 0.05,
            longitude: centerLon
        )
        let spanLat = rawSpanLat * 2.0 + 0.2
        let spanLon = rawSpanLon + 0.05

        withAnimation {
            region = MKCoordinateRegion(
                center: adjustedCenter,
                span: MKCoordinateSpan(latitudeDelta: max(spanLat, 0.05), longitudeDelta: max(spanLon, 0.05))
            )
        }
    }

}

#Preview {
    MapScreen()
}

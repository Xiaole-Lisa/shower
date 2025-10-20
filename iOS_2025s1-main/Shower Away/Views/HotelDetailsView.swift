//
//  HotelDetailsView.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import SwiftUI
import Amplify

enum ActiveAlert: Identifiable {
    case unavailable, zeroGuests
    
    var id: String {
        switch self {
        case .unavailable:
            return "unavailable"
        case .zeroGuests:
            return "zeroGuests"
        }
    }
}

struct HotelDetailsView: View {
    @Environment(\.colorScheme) var colorScheme
    let hotel: Hotel
    // Collect all not null img
    var hotelImages: [String] {
        [hotel.poolImg, hotel.bedroomImg, hotel.deskImg, hotel.showerImg].compactMap { $0 }
    }
    
    // MARK: - State
    @State private var selectedDate = Date()
    @State private var isDatePickerPresented = false
    
    @State private var numberOfAdults = 2
    @State private var numberOfChildren = 0
    @State private var isPeoplePickerPresented = false
    @State private var specialRequests = ""
    
    @State private var selectedCheckInTime: String? = nil
    
    @State private var showConfirmationSheet = false
    @State var isBookingConfirmed = false
    @State private var activeAlert: ActiveAlert?
    
    @Environment(\.presentationMode) var presentationMode  // Allows us to dismiss the view
    @EnvironmentObject var bookingManager: BookingManager
    @StateObject private var rateVM = HotelRateViewModel()
    @StateObject private var feeVM = HotelFeeViewModel()
    
    // MARK: - Colors / Style
    private var backgroundColor: Color {
        Color(.systemBackground)
    }
    private var cardBackgroundColor: Color {
        Color(.secondarySystemBackground)
    }
    private var textColor: Color {
        Color.primary
    }
    private var placeholderColor: Color {
        Color.secondary
    }
    private var accentColor: Color {
        Color.primary
    }
    
    // MARK: - Custom Time Formatting
    /// Returns a custom formatted time string.
    /// - For midnight (hour == 0), it shows as "0:mm AM" instead of "12:mm AM".
    /// - For noon and other hours, it follows typical 12‑hour formatting.
    func customTimeString(from date: Date) -> String {
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: date)
        let minute = calendar.component(.minute, from: date)
        let minuteString = String(format: "%02d", minute)
        
        // For midnight, display 0:xx AM; for noon, use 12; for other PM times subtract 12.
        if hour == 0 {
            return "0:\(minuteString) AM"
        } else if hour == 12 {
            return "12:\(minuteString) PM"
        } else if hour < 12 {
            return "\(hour):\(minuteString) AM"
        } else {
            return "\(hour - 12):\(minuteString) PM"
        }
    }
    
    // MARK: - Time Slot Generation
    /// Returns available time slots from the backend
    private var availableSlots: [String] {
        let dateString = formattedAPIDate(date: selectedDate)
        let available = rateVM.rates
            .filter { $0.date == dateString }
            .map { rate in
                // Convert 24-hour format (e.g. "08:00-11:00") to 12-hour format (e.g. "8:00 AM - 11:00 AM")
                let parts = rate.timeSlot.components(separatedBy: "-")
                guard parts.count == 2,
                      let startTime = timeStringTo12Hour(parts[0].trimmingCharacters(in: .whitespaces)),
                      let endTime = timeStringTo12Hour(parts[1].trimmingCharacters(in: .whitespaces)) else {
                    return rate.timeSlot
                }
                return "\(startTime) - \(endTime)"
            }
            .sorted { slot1, slot2 in
                // Extract start time for comparison
                let startTime1 = slot1.components(separatedBy: " - ")[0]
                let startTime2 = slot2.components(separatedBy: " - ")[0]
                
                // Convert time to comparable format
                let formatter = DateFormatter()
                formatter.dateFormat = "h:mm a"
                formatter.locale = Locale(identifier: "en_US_POSIX")
                
                guard let date1 = formatter.date(from: startTime1),
                      let date2 = formatter.date(from: startTime2) else {
                    return false
                }
                
                return date1 < date2
            }
        return available
    }
    
    // MARK: - Time Formatting Helpers
    /// Converts 24-hour time string (e.g. "08:00") to 12-hour format (e.g. "8:00 AM")
    func timeStringTo12Hour(_ time24: String) -> String? {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        
        guard let date = formatter.date(from: time24) else { return nil }
        
        formatter.dateFormat = "h:mm a"
        return formatter.string(from: date)
    }
    
    // MARK: - Date Parsing Helper
    /// Attempts to parse a custom time string like "0:00 AM" or "11:30 PM".
    /// First tries "h:mm a" (1...12), then falls back to "K:mm a" (0...11).
    func dateFromCustomTimeString(_ timeString: String) -> Date? {
        let formatterStandard = DateFormatter()
        formatterStandard.dateFormat = "h:mm a"
        formatterStandard.locale = Locale(identifier: "en_US_POSIX")
        formatterStandard.isLenient = true
        
        // Try standard 12-hour format first.
        if let date = formatterStandard.date(from: timeString) {
            return date
        }
        
        // If that fails (e.g., "0:00 AM"), try 0-based hour format.
        let formatterZeroBased = DateFormatter()
        formatterZeroBased.dateFormat = "K:mm a"
        formatterZeroBased.locale = Locale(identifier: "en_US_POSIX")
        formatterZeroBased.isLenient = true
        
        return formatterZeroBased.date(from: timeString)
    }
    
    // MARK: - Availability Check
    /// Checks if a given slot is still in the future if selectedDate is "today".
    /// Otherwise, if the date is in the future, all slots are available.
    func isTimeSlotAvailable(_ slot: String) -> Bool {
        let calendar = Calendar.current
        let todayStart = calendar.startOfDay(for: Date())
        let selectedDayStart = calendar.startOfDay(for: selectedDate)
        
        // If the selected date is beyond today, all slots are available.
        if selectedDayStart > todayStart { return true }
        
        // Otherwise, parse the slot's start time and combine it with "today".
        let parts = slot.components(separatedBy: " - ")
        guard let startTimeString = parts.first else {
            return false
        }
        
        // Parse the custom time (handles "0:00 AM", etc.).
        guard let slotTime = dateFromCustomTimeString(startTimeString) else {
            return false
        }
        
        // Build "today at slotTime".
        let now = Date()
        var todayComponents = calendar.dateComponents([.year, .month, .day], from: now)
        let slotComponents = calendar.dateComponents([.hour, .minute], from: slotTime)
        todayComponents.hour = slotComponents.hour
        todayComponents.minute = slotComponents.minute
        
        guard let slotDateToday = calendar.date(from: todayComponents) else {
            return false
        }
        
        // It's available if it starts in the future.
        return slotDateToday > now
    }
    
    // MARK: - Body
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                
                // 1) Image Carousel
                TabView {
                    ForEach(hotelImages, id: \.self) { imageUrl in
                        AsyncImage(url: URL(string: imageUrl)) { image in
                            image
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: 300)
                                .clipped()
                        } placeholder: {
                            Color.gray.opacity(0.3)
                                .frame(height: 300)
                                .overlay(
                                    ProgressView()
                                )
                        }
                    }
                }
                .tabViewStyle(PageTabViewStyle())
                .frame(height: 300)
                .padding(.top)
                
                // 2) Hotel Name + Address
                VStack(alignment: .leading, spacing: 5) {
                    HStack{
                        Text(hotel.hotelName)
                            .font(.title)
                            .bold()
                            .foregroundColor(textColor)
                        Spacer()
                        HStack(spacing: 2) {
                                    Text(String(format: "%.0f", hotel.stars))
                                        .font(.title2)
                                        .foregroundColor(accentColor)

                                    Image(systemName: "star.fill")
                                        .foregroundColor(accentColor)
                                }
                    }
                    
                    
                    HStack {
                        Text("$" + String(format: "%.2f", hotel.refreshRate) + "*")
                            .font(.title)
                        Image(systemName: "house")
                            .foregroundColor(.primary)
                        
                        if let url = URL(string: hotel.googleMapsLink) {
                                Link(destination: url) {
                                    Text(hotel.hotelLocation)
                                        .font(.subheadline)
                                        .foregroundColor(placeholderColor)
                                        .underline() // to indicate it's linkable
                                }
                            } else {
                                Text(hotel.hotelLocation)
                                    .font(.subheadline)
                                    .foregroundColor(placeholderColor) // for invalid link
                            }
                        
                    }
                    Text("* exluding taxes and fees")
                        .font(.subheadline)
                        .foregroundColor(placeholderColor)
                }
                .padding(.horizontal)
                
                // 3) Hotel Description
                //Text(hotel.hotelDescription)
                // .font(.body)
                // .foregroundColor(textColor)
                // .padding(.horizontal)
                
                // 4) Date Selection
                VStack(spacing: 10) {
                    Text("Select Your Date")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 8)
                        .background(
                            LinearGradient(
                                gradient: Gradient(colors: [Color.gray, Color.gray.opacity(0.5)]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(10)
                    
                    HStack {
                        Button(action: {
                            changeDate(by: -1)
                        }) {
                            Image(systemName: "chevron.left")
                                .foregroundColor(textColor)
                                .padding()
                                .background(cardBackgroundColor)
                                .overlay(
                                    Circle()
                                        .stroke(Color(.systemFill), lineWidth: 1)
                                )
                        }
                        
                        Spacer()
                        
                        Button(action: {
                            isDatePickerPresented.toggle()
                        }) {
                            HStack {
                                Image(systemName: "calendar")
                                    .foregroundColor(textColor)
                                Text(formattedDateNoTime(date: selectedDate))
                                    .bold()
                                    .foregroundColor(textColor)
                            }
                            .padding()
                            .background(cardBackgroundColor)
                            .cornerRadius(20)
                            .shadow(radius: 5)
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        Spacer()
                        
                        Button(action: {
                            changeDate(by: 1)
                        }) {
                            Image(systemName: "chevron.right")
                                .foregroundColor(textColor)
                                .padding()
                                .background(cardBackgroundColor)
                                .overlay(
                                    Circle()
                                        .stroke(Color(.systemFill), lineWidth: 1)
                                )
                        }
                    }
                    .padding(.horizontal)
                }
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .fill(cardBackgroundColor)
                        .shadow(radius: 5)
                )
                .padding(.horizontal)
                
                // 5) Booking Form
                VStack(spacing: 15) {
                    
                    // Check-in Time Label with Icon
                    HStack {
                        Label {
                            Text("Check-in Time")
                                .font(.headline)
                                .foregroundColor(textColor)
                        } icon: {
                            Image(systemName: "clock")
                                .foregroundColor(.orange)
                                .font(.system(size: 16, weight: .semibold))
                        }
                        Spacer()
                    }
                    .padding(.top)
                    .padding(.leading)
                    .onAppear {
                        Task {
                            await rateVM.fetchRates(for: hotel.hotelID)
                        }
                    }
                    
                    // Check-in Time Menu
                    if availableSlots.isEmpty {
                        HStack {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.orange)
                            Text("No available check-in slots for this date. Please select a different date.")
                                .font(.footnote)
                                .foregroundColor(.red)
                        }
                        .padding(.horizontal)
                    } else {
                        Menu {
                            ForEach(availableSlots, id: \.self) { slot in
                                Button {
                                    selectedCheckInTime = slot
                                } label: {
                                    HStack {
                                        Text(slot)
                                        if slot == selectedCheckInTime {
                                            Spacer()
                                            Image(systemName: "checkmark")
                                        }
                                    }
                                }
                            }
                        } label: {
                            HStack(spacing: 4) {
                                Text(selectedCheckInTime ?? "Select check‑in time")
                                Image(systemName: "chevron.down")
                                    .font(.subheadline)
                            }
                            .padding(.vertical, 8)
                            .padding(.horizontal, 12)
                            .background(cardBackgroundColor)
                            .cornerRadius(8)
                        }
                        .padding(.horizontal)
                        .onAppear {
                            // If none selected yet, pick the first available slot
                            if selectedCheckInTime == nil, let first = availableSlots.first {
                                selectedCheckInTime = first
                            }
                            Task {
                                await rateVM.fetchRates(for: hotel.hotelID)
                                await feeVM.fetchFees(for: hotel.hotelID)
                            }
                        }
                        .onChange(of: selectedDate) { _ in
                            Task {
                                await rateVM.fetchRates(for: hotel.hotelID)
                                await feeVM.fetchFees(for: hotel.hotelID)
                            }
                        }
                    }
                    
                    // Guests Button
                    Button(action: {
                        isPeoplePickerPresented.toggle()
                    }) {
                        HStack {
                            Text("Guests")
                                .foregroundColor(placeholderColor)
                            Spacer()
                            Text("\(numberOfAdults) Adults, \(numberOfChildren) Children")
                                .foregroundColor(textColor)
                        }
                        .padding()
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color(.systemFill), lineWidth: 1)
                        )
                        .background(cardBackgroundColor)
                        .cornerRadius(10)
                    }
                    .buttonStyle(PlainButtonStyle())
                    .padding(.horizontal)
                    
                    // Special Requests
                    TextField("Any Special Requests (if applicable)", text: $specialRequests)
                        .padding()
                        .background(cardBackgroundColor)
                        .cornerRadius(10)
                        .overlay(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color(.systemFill), lineWidth: 1)
                        )
                        .keyboardType(.default)
                        .padding(.horizontal)
                    
                    // Book Button
                    Button(action: {
                        if numberOfAdults == 0 {
                            activeAlert = .zeroGuests
                        } else {
                            showConfirmationSheet = true
                        }
                    }) {
                        Text("Request Booking")
                            .font(.headline)
                            .foregroundColor(colorScheme == .dark ? .black : .white)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(accentColor)
                            .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    .disabled(availableSlots.isEmpty || selectedCheckInTime == nil)
                    .alert(item: $activeAlert) { alertType in
                        switch alertType {
                        case .unavailable:
                            return Alert(
                                title: Text("Hotel Not Available"),
                                message: Text("The selected hotel is currently unavailable for booking. Please contact us at hello@refresh.app for further assistance."),
                                dismissButton: .default(Text("OK"))
                            )
                        case .zeroGuests:
                            return Alert(
                                title: Text("Guests Required"),
                                message: Text("Please select at least one adult to proceed with the booking."),
                                dismissButton: .default(Text("OK"))
                            )
                        }
                    }
                    .sheet(isPresented: $showConfirmationSheet) {
                        BookingConfirmationSheet(
                            hotel: hotel,
                            selectedDate: selectedDate,
                            selectedCheckInTime: selectedCheckInTime ?? "N/A",
                            numberOfAdults: numberOfAdults,
                            numberOfChildren: numberOfChildren,
                            rate: selectedRate,
                            fee: selectedFee,
                            onConfirmBooking: {
                                Task {
                                    await applyBooking()
                                    bookingManager.shouldRefreshBookingList = true
                                }
                                self.presentationMode.wrappedValue.dismiss()
                                isBookingConfirmed = true
                            },
                            isBookingConfirmed: isBookingConfirmed
                        )
                    }
                }
                .padding(.bottom, 20)
                .background(
                    RoundedRectangle(cornerRadius: 15)
                        .fill(cardBackgroundColor)
                        .shadow(radius: 5)
                )
                .padding()
            }
        }
        .navigationTitle("Hotel Details")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $isDatePickerPresented) {
            VStack {
                DatePicker(
                    "Select Date",
                    selection: $selectedDate,
                    in: Date()...,  // Only allow dates from today onwards
                    displayedComponents: .date
                )
                .datePickerStyle(GraphicalDatePickerStyle())
                .onChange(of: selectedDate) { _ in
                    isDatePickerPresented = false
                }
                .padding()
            }
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $isPeoplePickerPresented) {
            VStack {
                PeoplePickerView(
                    numberOfAdults: $numberOfAdults,
                    numberOfChildren: $numberOfChildren
                )
                .padding()
            }
            .presentationDetents([.height(200), .medium])
            .presentationDragIndicator(.visible)
        }
    }
    
    // MARK: - Booking Logic (ToDO)
    
    // Convert hotel id to int
    func extractHotelID(_ fullID: String) -> Int? {
        let digits = fullID.suffix(3)
        return Int(digits)
    }
    
    func applyBooking() async {
        let formattedSelectedDate = formattedDateNoAt(date: selectedDate)
        let bookingTime = "\(formattedSelectedDate) \(selectedCheckInTime ?? "N/A")"
        
        guard let idAsInt = extractHotelID(hotel.hotelID) else {
                print("Invalid hotel ID format: \(hotel.hotelID)")
                return
            }
        
        var bookingOrder = BookingOrder(
            bookingId: "booking_\(UUID().uuidString)",
            bookedAt: formattedDate(date: Date()),
            bookedHotelAddress: hotel.hotelLocation,
            bookedHotelId: idAsInt, // use the converted int id
            bookedHotelName: hotel.hotelName,
            bookingStatus: .requested,
            bookingTime: bookingTime,
            customerEmail: "",
            customerId: "",
            customerName: "",
            requests: specialRequests,
            numAdults: numberOfAdults,
            numChildren: numberOfChildren
        )
        
        do {
            let attributes = try await Amplify.Auth.fetchUserAttributes()
            var customerEmail = ""
            var customerId = ""
            var givenName = ""
            var familyName = ""
            
            for attribute in attributes {
                switch attribute.key {
                case .email:
                    customerEmail = attribute.value
                case .sub:
                    customerId = attribute.value
                case .givenName:
                    givenName = attribute.value
                case .familyName:
                    familyName = attribute.value
                default:
                    break
                }
            }
            
            let customerName = "\(givenName) \(familyName)".trimmingCharacters(in: .whitespaces)
            bookingOrder = BookingOrder(
                bookingId: bookingOrder.bookingId,
                bookedAt: bookingOrder.bookedAt,
                bookedHotelAddress: bookingOrder.bookedHotelAddress,
                bookedHotelId: bookingOrder.bookedHotelId,
                bookedHotelName: bookingOrder.bookedHotelName,
                bookingStatus: bookingOrder.bookingStatus,
                bookingTime: bookingOrder.bookingTime,
                customerEmail: customerEmail,
                customerId: customerId,
                customerName: customerName,
                requests: bookingOrder.requests,
                numAdults: bookingOrder.numAdults,
                numChildren: bookingOrder.numChildren
            )
            
            try await sendBookingOrder(bookingOrder)
            print("Booking successful")
        } catch let error as APIError {
            print("Failed due to API error: ", error)
        } catch {
            print("Unexpected error: \(error)")
        }
    }
    
    func sendBookingOrder(_ bookingOrder: BookingOrder) async throws {
        let maxRetries = 3
        var currentAttempt = 0
        
        while currentAttempt < maxRetries {
            do {
                let bookingData = try JSONEncoder().encode(bookingOrder)
                guard
                    let bookingDictionary = try JSONSerialization.jsonObject(
                        with: bookingData,
                        options: []
                    ) as? [String: Any]
                else {
                    throw NSError(domain: "Invalid JSON", code: 0, userInfo: nil)
                }
                
                let requestData: [String: Any] = [
                    "action": "saveOrder",
                    "data": bookingDictionary
                ]
                
                let jsonData = try JSONSerialization.data(withJSONObject: requestData, options: [])
                let restOptions = RESTRequest(apiName: "saveOrders", path: "/saveOrders", body: jsonData)
                
                let data = try await Amplify.API.post(request: restOptions)
                let responseString = String(decoding: data, as: UTF8.self)
                print("Success: \(responseString)")
                return
            } catch let error as APIError {
                currentAttempt += 1
                print("Attempt \(currentAttempt) failed due to API error: ", error)
                if currentAttempt >= maxRetries {
                    print("All retry attempts failed.")
                    throw error
                }
            } catch {
                print("Unexpected error: \(error)")
                throw error
            }
        }
    }
    
    // MARK: - Date Helpers
    func changeDate(by days: Int) {
        let newDate = Calendar.current.date(byAdding: .day, value: days, to: selectedDate) ?? selectedDate
        // Prevent selecting a past date
        selectedDate = max(newDate, Date())
    }
    
    func formattedDate(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d yyyy h:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: date)
    }
    
    func formattedDateNoAt(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d yyyy"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: date)
    }
    
    func formattedDateNoTime(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d yyyy"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: date)
    }
    
    var selectedRate: HotelRate? {
        let dateString = formattedAPIDate(date: selectedDate)
        guard let time = selectedCheckInTime,
              let slot = convertTimeSlotTo24Hour(time) else { return nil }
//        print("dateString: \(dateString), time: \(time), slot: \(slot)")
//        print("rateVM.rates.first: \(rateVM.rates.first)")
//        print(rateVM.rates.first { $0.date == dateString && $0.timeSlot == slot })
        return rateVM.rates.first { $0.date == dateString && $0.timeSlot == slot }
    }
    
    var selectedFee: HotelFee? {
        let dateString = formattedAPIDate(date: selectedDate)
        guard let time = selectedCheckInTime,
              let slot = convertTimeSlotTo24Hour(time) else { return nil }
//        print("dateString: \(dateString), time: \(time), slot: \(slot)")
//        print("feeVM.fees.first: \(feeVM.fees.first)")
//        print(feeVM.fees.first { $0.date == dateString && $0.timeSlot == slot })
        return feeVM.fees.first { $0.date == dateString && $0.timeSlot == slot }
    }
    
    // tool method
    func formattedAPIDate(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = TimeZone(identifier: "UTC")  // Use UTC time zone
        return formatter.string(from: date)
    }
    
    // tool method: convert "8:00 AM - 11:00 AM" to "08:00-11:00"
    func convertTimeSlotTo24Hour(_ slot: String) -> String? {
        let parts = slot.components(separatedBy: " - ")
        guard parts.count == 2 else { return nil }
        let start = parts[0].trimmingCharacters(in: .whitespaces)
        let end = parts[1].trimmingCharacters(in: .whitespaces)
        guard let start24 = timeStringTo24Hour(start),
              let end24 = timeStringTo24Hour(end) else { return nil }
        return "\(start24)-\(end24)"
    }
    
    // tool method: convert "8:00 AM" to "08:00"
    func timeStringTo24Hour(_ time: String) -> String? {
        let formatter = DateFormatter()
        formatter.dateFormat = "h:mm a"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        if let date = formatter.date(from: time) {
            let outFormatter = DateFormatter()
            outFormatter.dateFormat = "HH:mm"
            outFormatter.locale = Locale(identifier: "en_US_POSIX")
            return outFormatter.string(from: date)
        }
        return nil
    }
}

// MARK: - People Picker
struct PeoplePickerView: View {
    @Binding var numberOfAdults: Int
    @Binding var numberOfChildren: Int
    
    var body: some View {
        VStack(spacing: 25) {
            StepperView(label: "Adults", subLabel: "Maximum 2", count: $numberOfAdults, maxCount: 2)
            StepperView(label: "Children", subLabel: "Put ages in special requests", count: $numberOfChildren, maxCount: 2)
        }
        .padding()
    }
}

struct StepperView: View {
    let label: String
    let subLabel: String
    @Binding var count: Int
    let maxCount: Int
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(label)
                    .font(.headline)
                    .fontWeight(.bold)
                Text(subLabel)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            Spacer()
            HStack(spacing: 4) {
                Button(action: {
                    if count > 0 { count -= 1 }
                }) {
                    Image(systemName: "minus.circle")
                        .foregroundColor(.pink)
                        .font(.system(size: 30))
                }
                Text("\(count)")
                    .font(.system(size: 20))
                    .fontWeight(.semibold)
                    .frame(width: 40, alignment: .center)
                Button(action: {
                    if count < maxCount { count += 1 }
                }) {
                    Image(systemName: "plus.circle")
                        .foregroundColor(.pink)
                        .font(.system(size: 30))
                }
            }
        }
        .padding(.vertical, 10)
    }
}

// MARK: - Image Carousel
struct ImageCarouselView: View {
    let images: [String]
    
    var body: some View {
        TabView {
            ForEach(images, id: \.self) { imageUrl in
                AsyncImage(url: URL(string: imageUrl)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .clipped()
            }
        }
        .tabViewStyle(PageTabViewStyle())
    }
}

// MARK: - Preview
struct HotelDetailsView_Previews: PreviewProvider {
    static var previews: some View {
        HotelDetailsView(hotel: Hotel(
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
        ))
        .environmentObject(BookingManager())
    }
}

//
//  BookingManager.swift
//  Shower Away
//
//  Created by 李靖 on 30/9/2024.
//

import Foundation
import SwiftUI
import Combine

class BookingManager: ObservableObject {
    @Published var shouldRefreshBookingList: Bool = false
}

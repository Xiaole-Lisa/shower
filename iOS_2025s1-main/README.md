# Refresh - Luxury Short-Stay Hotel App

[![Swift](https://img.shields.io/badge/Swift-5.7-orange.svg)](https://swift.org)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android-blue.svg)](https://www.apple.com/ios)
[![Version](https://img.shields.io/badge/Version-1.6.1-green.svg)](https://github.com/your-repository)

**Refresh** is a premium short-stay booking app connecting travelers to luxury hotel rooms without the overnight. Enjoy refreshing showers, plush bedding, fast WiFi, work desks, and access to top-tier amenities, perfect for beachgoers, remote workers, and day travelers.

## Table of Contents
- [Introduction](#introduction)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture Overview](#architecture-overview)
- [App Flow](#app-flow)
- [Project Structure](#project-structure)
- [Version Information](#version-information)

## Introduction

**Refresh** makes it easy to book premium hotel rooms for short stays. Whether you need a luxurious shower, a quick nap, or a quiet space to work, Refresh connects you to top-tier hotels with a seamless booking experience. The app features a user-friendly interface and secure backend powered by AWS.

The project incorporates advanced mobile development practices with a cloud-based infrastructure to provide a fast, reliable, and scalable experience.

## Features

- **Explore Premium Shower Rooms**: Search and browse luxurious shower facilities at top hotels and resorts.
- **Instant Booking**: Real-time booking system with the ability to choose available time slots.
- **Reservation Management**: View, modify, or cancel your reservations directly from the app.
- **Push Notifications**: Get instant alerts about your booking status and reminders.
- **Secure User Authentication**: User data is protected with secure login and password recovery options.
- **Offline Availability**: Browse available shower facilities even when offline (limited functionality).
- **Multi-Platform Support**: The app is available for both iOS and Android platforms.

## Tech Stack

- **Frontend:**
  - **SwiftUI** (for iOS)
  - **UIKit** (for legacy views on iOS)
  
- **Backend:**
  - **AWS Amplify**: Simplified backend development for mobile apps, integrating with AWS services like API Gateway, Lambda, and DynamoDB.
  - **AWS Lambda**: Serverless computing for scalable backend logic.
  - **Amazon DynamoDB**: NoSQL database that stores booking and user-related data.
  
- **Other Tools:**
  - **Figma**: For UI/UX design and prototyping.
  - **RESTful API**: For app-backend communication.

## Architecture Overview

**Refresh** adopts a **Modular MVVM Architecture** (Model-View-ViewModel), separating the business logic, UI, and data models for better scalability, maintainability, and testability.

- **Model**: Contains the data and logic representing the booking system, hotels, and user information.
- **View**: The user interface components (built with SwiftUI for iOS and Jetpack Compose for Android).
- **ViewModel**: Manages the interaction between the View and Model, handling state management and user interaction.

Backend services are powered by **AWS Amplify**, which provides secure, scalable, and real-time data synchronization through AWS Lambda functions and DynamoDB as the primary storage solution.

### Key Backend Services:
- **AWS Amplify**: Manages user authentication, APIs, and cloud resources.
- **AWS API Gateway**: Provides the RESTful API interface for booking and hotel data.
- **AWS Lambda**: Executes serverless functions for business logic, such as handling bookings, cancellations, and fetching available shower rooms.
- **Amazon DynamoDB**: Stores user information, booking records, and hotel data in a high-performance NoSQL database.

## App Flow

- **Splash Screen**: Displays the app's branding and prepares the user experience.
- **User Authentication**: Users can log in, sign up, or recover passwords.
- **Browse Shower Rooms**: Users can explore available hotels and their luxurious shower facilities.
- **Book a Room**: Users select a preferred time slot and book their desired shower experience.
- **Manage Bookings**: Users can view a list of all their bookings, cancel reservations, or edit future bookings.
- **Push Notifications**: The app provides real-time notifications for booking confirmations, cancellations, and reminders.

## Project Structure
```
ShowerAway/
├── Amplify/                # AWS Amplify configuration and related files
├── iOS/                    # iOS app code
│   ├── Views/              # SwiftUI Views
│   ├── ViewModels/         # ViewModel files (MVVM architecture)
│   ├── Models/             # Data models for bookings and hotels
│   └── Resources/          # Assets, Info.plist, etc.
├── shared/                 # Shared code between iOS and Android (e.g., networking layer)
└── README.md
```

## Version Information

- **Version**: 1.6.2
- **Release Date**: May 22, 2025

### Release Notes

- **v1.6.2**:
  - Company rebrand: updated app name and logo from **Shower Away** to **Refresh**.
  - LA launch focus: updated hotel data including address, images, and visibility settings.
  - Dynamic pricing and tax: bookings now reflect real-time price, tax, and time slot availability from DynamoDB.
  - Improved map functionality: hotel pins only display based on the user’s selected region.
  - Enhanced booking experience: users can now tap prices to proceed, and access hotel map/address links directly.
  - Booking confirmation email redesigned with improved layout and content.
  - Added Lambda function to send reservation request emails to partner hotels.

- **v1.6.1**:
  - Initial release of **Shower Away** with key features:
    - User authentication (sign in, sign up, password recovery).
    - Browse and book luxury shower rooms.
    - Manage bookings (view, modify, cancel).
    - Push notifications for booking reminders and status updates.
    - Offline mode for browsing shower rooms.

- **v1.5.0**:
  - Beta testing version.
  - Added offline mode for browsing available shower rooms.
  - Enhanced error handling for booking management.
  - Improved UI/UX consistency across both Android and iOS platforms.
  - Completed integration with AWS Amplify for backend services.

- **v1.4.0**:
  - Implemented push notifications for booking reminders.
  - Enhanced user profile management:
    - Edit personal details (name, contact information).
    - Improved region selection and phone number validation.
  - Added booking modification feature for users to change dates or cancel bookings.
  - Improved performance of the booking confirmation process.

- **v1.3.0**:
  - Completed integration of backend services for booking management using AWS Lambda and DynamoDB.
  - Added booking history functionality for users to review past reservations.
  - Introduced dynamic pricing support in the booking flow.
  - Improved app reliability under poor network conditions.
  - Enhanced UI for booking confirmation and error handling.

- **v1.2.0**:
  - Enhanced booking features:
    - Users can view details of available shower rooms with amenities and prices.
    - Users can select check-in times based on availability.
  - Added country and region selection for user profile during sign-up.
  - Improved validation logic for booking restrictions based on date and time.

- **v1.1.0**:
  - Added support for user authentication using AWS Cognito.
  - Enabled social login support for Google and Facebook.
  - Improved the UI for login and registration to support multilingual prompts.
  - Implemented core MVVM architecture for both iOS (SwiftUI) and Android (Jetpack Compose) platforms.
  - Added support for storing reservations locally using Core Data on iOS.

- **v1.0.0**:
  - Alpha release for internal testing.
  - Implemented core functionality:
    - Basic user authentication.
    - Initial layout of shower room booking pages.
    - Booking list to manage user reservations.
  - Set up project structure with shared components for both Android and iOS platforms.
  - Initial AWS Amplify setup for data syncing and authentication.


### Upcoming Features

- **v1.6.3**:
  - Add new regions and more hotels.

---

Thank you for exploring **Refresh**! Feel free to contact us for any inquiries or feedback at [refresh.app@outlook.com](mailto:refresh.app@outlook.com).



## Update date:
05/22/2025

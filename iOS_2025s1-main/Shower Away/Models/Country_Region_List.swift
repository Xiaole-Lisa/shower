//
//  Country_Region_List.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//

import Foundation

struct Country: Identifiable, Hashable, Equatable {
    var id: String { name }
    let name: String
    let code: String
    let regions: [Region]
}

struct Region: Identifiable, Hashable, Equatable {
    var id: String { name }
    let name: String
    var phoneCode: String
}


// Expanded data structure
let countryData: [Country] = [
    Country(name: "Australia", code: "+61", regions: [
        Region(name: "NA / Other", phoneCode: "+61"),
        Region(name: "NSW", phoneCode: "+61"),
        Region(name: "Vic", phoneCode: "+61"),
        Region(name: "Qld", phoneCode: "+61"),
        Region(name: "WA", phoneCode: "+61"),
        Region(name: "SA", phoneCode: "+61"),
        Region(name: "Tas", phoneCode: "+61"),
        Region(name: "ACT", phoneCode: "+61"),
        Region(name: "NT", phoneCode: "+61")
    ]),
    Country(name: "United States", code: "+1", regions: [
        Region(name: "California", phoneCode: "+1"),
        Region(name: "New York", phoneCode: "+1"),
        Region(name: "Texas", phoneCode: "+1"),
        Region(name: "Florida", phoneCode: "+1"),
        Region(name: "Illinois", phoneCode: "+1"),
        Region(name: "Pennsylvania", phoneCode: "+1"),
        Region(name: "Ohio", phoneCode: "+1"),
        Region(name: "Georgia", phoneCode: "+1"),
        Region(name: "North Carolina", phoneCode: "+1"),
        Region(name: "Michigan", phoneCode: "+1"),
        Region(name: "New Jersey", phoneCode: "+1"),
        Region(name: "Virginia", phoneCode: "+1"),
        Region(name: "Washington", phoneCode: "+1"),
        Region(name: "Arizona", phoneCode: "+1"),
        Region(name: "Massachusetts", phoneCode: "+1"),
        Region(name: "Tennessee", phoneCode: "+1"),
        Region(name: "Indiana", phoneCode: "+1"),
        Region(name: "Oklahoma", phoneCode: "+1"),
        Region(name: "New Mexico", phoneCode: "+1"),
        Region(name: "Missouri", phoneCode: "+1"),
        Region(name: "Maryland", phoneCode: "+1"),
        Region(name: "Wisconsin", phoneCode: "+1"),
        Region(name: "Colorado", phoneCode: "+1"),
        Region(name: "Minnesota", phoneCode: "+1"),
        Region(name: "South Carolina", phoneCode: "+1")
    ]),
    Country(name: "Canada", code: "+1", regions: [
        Region(name: "Ontario", phoneCode: "+1"),
        Region(name: "Quebec", phoneCode: "+1"),
        Region(name: "British Columbia", phoneCode: "+1"),
        Region(name: "Alberta", phoneCode: "+1"),
        Region(name: "NA / Other", phoneCode: "+1")
    ]),
    Country(name: "United Kingdom", code: "+44", regions: [
        Region(name: "England", phoneCode: "+44"),
        Region(name: "Scotland", phoneCode: "+44"),
        Region(name: "Wales", phoneCode: "+44"),
        Region(name: "Northern Ireland", phoneCode: "+44"),
        Region(name: "NA / Other", phoneCode: "+44")
    ]),
    Country(name: "Germany", code: "+49", regions: [
        Region(name: "Bavaria", phoneCode: "+49"),
        Region(name: "Berlin", phoneCode: "+49"),
        Region(name: "Hamburg", phoneCode: "+49"),
        Region(name: "Hesse", phoneCode: "+49"),
        Region(name: "NA / Other", phoneCode: "+49")
    ]),
    Country(name: "France", code: "+33", regions: [
        Region(name: "Île-de-France", phoneCode: "+33"),
        Region(name: "Provence-Alpes-Côte d'Azur", phoneCode: "+33"),
        Region(name: "Nouvelle-Aquitaine", phoneCode: "+33"),
        Region(name: "Occitanie", phoneCode: "+33"),
        Region(name: "NA / Other", phoneCode: "+33")
    ]),
    Country(name: "Italy", code: "+39", regions: [
        Region(name: "Lombardy", phoneCode: "+39"),
        Region(name: "Lazio", phoneCode: "+39"),
        Region(name: "Sicily", phoneCode: "+39"),
        Region(name: "Veneto", phoneCode: "+39"),
        Region(name: "NA / Other", phoneCode: "+39")
    ]),
    Country(name: "India", code: "+91", regions: [
        Region(name: "Maharashtra", phoneCode: "+91"),
        Region(name: "Tamil Nadu", phoneCode: "+91"),
        Region(name: "Karnataka", phoneCode: "+91"),
        Region(name: "Delhi", phoneCode: "+91"),
        Region(name: "NA / Other", phoneCode: "+91")
    ]),
    Country(name: "China", code: "+86", regions: [
        Region(name: "Beijing", phoneCode: "+86"),
        Region(name: "Shanghai", phoneCode: "+86"),
        Region(name: "Guangdong", phoneCode: "+86"),
        Region(name: "Sichuan", phoneCode: "+86"),
        Region(name: "NA / Other", phoneCode: "+86")
    ]),
    Country(name: "Japan", code: "+81", regions: [
        Region(name: "Tokyo", phoneCode: "+81"),
        Region(name: "Osaka", phoneCode: "+81"),
        Region(name: "Kyoto", phoneCode: "+81"),
        Region(name: "Hokkaido", phoneCode: "+81"),
        Region(name: "NA / Other", phoneCode: "+81")
    ]),
    Country(name: "Brazil", code: "+55", regions: [
        Region(name: "São Paulo", phoneCode: "+55"),
        Region(name: "Rio de Janeiro", phoneCode: "+55"),
        Region(name: "Minas Gerais", phoneCode: "+55"),
        Region(name: "Bahia", phoneCode: "+55"),
        Region(name: "NA / Other", phoneCode: "+55")
    ]),
    Country(name: "Russia", code: "+7", regions: [
        Region(name: "Moscow", phoneCode: "+7"),
        Region(name: "Saint Petersburg", phoneCode: "+7"),
        Region(name: "Siberia", phoneCode: "+7"),
        Region(name: "Urals", phoneCode: "+7"),
        Region(name: "NA / Other", phoneCode: "+7")
    ]),
    Country(name: "South Korea", code: "+82", regions: [
        Region(name: "Seoul", phoneCode: "+82"),
        Region(name: "Busan", phoneCode: "+82"),
        Region(name: "Incheon", phoneCode: "+82"),
        Region(name: "Gyeonggi", phoneCode: "+82"),
        Region(name: "NA / Other", phoneCode: "+82")
    ]),
    Country(name: "Mexico", code: "+52", regions: [
        Region(name: "Mexico City", phoneCode: "+52"),
        Region(name: "Jalisco", phoneCode: "+52"),
        Region(name: "Nuevo León", phoneCode: "+52"),
        Region(name: "Puebla", phoneCode: "+52"),
        Region(name: "NA / Other", phoneCode: "+52")
    ]),
    Country(name: "South Africa", code: "+27", regions: [
        Region(name: "Gauteng", phoneCode: "+27"),
        Region(name: "Western Cape", phoneCode: "+27"),
        Region(name: "KwaZulu-Natal", phoneCode: "+27"),
        Region(name: "Eastern Cape", phoneCode: "+27"),
        Region(name: "NA / Other", phoneCode: "+27")
    ]),
    Country(name: "New Zealand", code: "+64", regions: [
        Region(name: "Auckland", phoneCode: "+64"),
        Region(name: "Wellington", phoneCode: "+64"),
        Region(name: "Canterbury", phoneCode: "+64"),
        Region(name: "Otago", phoneCode: "+64"),
        Region(name: "NA / Other", phoneCode: "+64")
    ]),
    Country(name: "Saudi Arabia", code: "+966", regions: [
        Region(name: "Riyadh", phoneCode: "+966"),
        Region(name: "Mecca", phoneCode: "+966"),
        Region(name: "Medina", phoneCode: "+966"),
        Region(name: "Eastern Province", phoneCode: "+966"),
        Region(name: "NA / Other", phoneCode: "+966")
    ]),
    Country(name: "Argentina", code: "+54", regions: [
        Region(name: "Buenos Aires", phoneCode: "+54"),
        Region(name: "Córdoba", phoneCode: "+54"),
        Region(name: "Santa Fe", phoneCode: "+54"),
        Region(name: "Mendoza", phoneCode: "+54"),
        Region(name: "NA / Other", phoneCode: "+54")
    ]),
    Country(name: "Nigeria", code: "+234", regions: [
        Region(name: "Lagos", phoneCode: "+234"),
        Region(name: "Abuja", phoneCode: "+234"),
        Region(name: "Kano", phoneCode: "+234"),
        Region(name: "Rivers", phoneCode: "+234"),
        Region(name: "NA / Other", phoneCode: "+234")
    ]),
    Country(name: "Turkey", code: "+90", regions: [
        Region(name: "Istanbul", phoneCode: "+90"),
        Region(name: "Ankara", phoneCode: "+90"),
        Region(name: "Izmir", phoneCode: "+90"),
        Region(name: "Antalya", phoneCode: "+90"),
        Region(name: "NA / Other", phoneCode: "+90")
    ]),
    // Add more countries and regions as needed
]

//
//  AboutUsView.swift
//  Shower Away
//
//  Created by 李靖 on 2/9/2024.
//

import SwiftUI
import WebKit

struct AboutUsView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // Section 1
                CardView {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("REFRESH.APP")
                            .font(.footnote)
                            .bold()
                            .foregroundColor(.secondary)
                        Text("About Us")
                            .font(.title)
                            .bold()
                            .foregroundColor(.primary)
                        
                        Image("Hotel") // Replace with an appropriate image name
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .cornerRadius(10)
                        
                        Text("""
                        "Book a stunning hotel room in Los Angeles for a few hours, complete with complimentary access to some of the best swimming pools and facilities in town. Enjoy a productive workspace with free wifi and luxurious amenities. Your room has the comfiest of beds and your refreshing shower includes fluffy white towels.
                        """)
                        .foregroundColor(.secondary)
                        .padding(.top)
                    }
                    .padding()
                }
                
                // Section 2 - Co-Founder
                CardView {
                    VStack(alignment: .leading, spacing: 10) {
                        
                        Text("MEET REFRESH.APP")
                            .font(.footnote)
                            .bold()
                            .foregroundColor(.secondary)

                        
                        Image("Peter") // Replace with an appropriate image name
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .cornerRadius(10)
                        
                        
                        Text("Co-Founder")
                            .font(.title)
                            .bold()
                            .foregroundColor(.primary)
                        
                        Text("Peter DeMoor")
                            .font(.title3)
                            .bold()
                            .foregroundColor(.primary)
                        
                        
                        Text("""
                        Peter has a uniquely strong background and deep connections within the hospitality industry. His qualifications include a degree in Hotel Management, with experience running and working for luxury properties within Australia and overseas, including Sheraton Hotels and Resorts. In his thirties, Peter became the youngest ever General Manager of a hotel management school in the Blue Mountains. He hosts the monthly Hotel Leaders podcast (available on [Apple Podcasts](https://podcasts.apple.com/au/podcast/hotel-leaders/id1698124800) & [Spotify](https://podcasters.spotify.com/pod/show/hotels/)).

                        Peter is working to bring other industry leaders and experts onboard and is an active member of the Australian start-up landscape. He is working alongside a strong team of [TechLauncher](https://comp.anu.edu.au/TechLauncher/) students from the Australian National University to create a platform and find out if Refresh.app will be Australia's newest tech start-up success!
                        """)
                        .foregroundColor(.secondary)
                    }
                    .padding()
                }
                
                // Section 3 - Showcase Video
                CardView {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Showcase Video")
                            .font(.title)
                            .bold()
                            .foregroundColor(.primary)
                        
                        Text("TECHLAUNCHER")
                            .font(.title3)
                            .bold()
                            .foregroundColor(.primary)
                        
                        Text("""
                        Australian National University (ANU) TechLaucher students have developed this app for our Los Angeles launch and showcased this achievement.
                        """)
                        .foregroundColor(.secondary)
                        
                        YouTubeWebView(videoID: "vOGsN1j2ZFc")
                            .frame(height: 200)
                            .cornerRadius(10)
                    }
                    .padding()
                }
            }
            .padding()
        }
        .navigationTitle("About")
    }
}

struct YouTubeWebView: UIViewRepresentable {
    let videoID: String
    func makeUIView(context: Context) -> WKWebView { WKWebView() }
    func updateUIView(_ uiView: WKWebView, context: Context) {
        let embedURL = URL(string: "https://www.youtube.com/embed/\(videoID)?playsinline=1")!
        let request = URLRequest(url: embedURL)
        uiView.scrollView.isScrollEnabled = false
        uiView.load(request)
    }
}

struct AboutUsView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            AboutUsView()
        }
    }
}


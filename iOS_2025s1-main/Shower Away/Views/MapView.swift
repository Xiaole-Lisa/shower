//
//  MapView.swift
//  Shower Away
//
//  Created by 李靖 on 17/8/2024.
//

import SwiftUI
import MapKit

struct MapView: UIViewRepresentable {
    @Binding var region: MKCoordinateRegion
    @Binding var mapType: MKMapType
    var annotations: [Hotel]
    var selectedHotelID: String?
    var onAnnotationTapped: (Hotel) -> Void

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView(frame: .zero)
        mapView.delegate = context.coordinator
        mapView.setRegion(region, animated: true)
        mapView.mapType = mapType
        mapView.showsUserLocation = true
        addAnnotations(to: mapView)
        return mapView
    }

    func updateUIView(_ mapView: MKMapView, context: Context) {
        mapView.setRegion(region, animated: true)
        mapView.mapType = mapType
        addAnnotations(to: mapView)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    private func addAnnotations(to mapView: MKMapView) {
        mapView.removeAnnotations(mapView.annotations)
        let annotations = self.annotations.map { hotel -> MKPointAnnotation in
            let annotation = MKPointAnnotation()
            annotation.coordinate = CLLocationCoordinate2D(latitude: hotel.hotelLatitude, longitude: hotel.hotelLongitude)
            annotation.title = "\(hotel.refreshRate)"
            annotation.subtitle = "\(hotel.hotelID)"
            return annotation
        }
        mapView.addAnnotations(annotations)
    }

    class Coordinator: NSObject, MKMapViewDelegate {
        var parent: MapView

        // Define our teal color (Hex #00AE8C) for UIKit
        let tealColor = UIColor(red: 0.0, green: 174.0/255.0, blue: 140.0/255.0, alpha: 1.0)

        init(_ parent: MapView) {
            self.parent = parent
        }

        func mapView(_ mapView: MKMapView, viewFor annotation: MKAnnotation) -> MKAnnotationView? {
            guard let annotation = annotation as? MKPointAnnotation else { return nil }

            let identifier = "HotelAnnotation"
            var view: MKAnnotationView

            if let dequeuedView = mapView.dequeueReusableAnnotationView(withIdentifier: identifier) {
                dequeuedView.annotation = annotation
                view = dequeuedView
            } else {
                view = MKAnnotationView(annotation: annotation, reuseIdentifier: identifier)
                view.canShowCallout = false
            }

            if let hotelID = annotation.subtitle,
               let hotel = parent.annotations.first(where: { $0.hotelID == hotelID }) {
                
                // Price label
                let priceLabel = UILabel()
                priceLabel.text = "\(hotel.refreshRate)"
                priceLabel.font = UIFont.boldSystemFont(ofSize: 14)
                priceLabel.textColor = .white
                priceLabel.textAlignment = .center

                // Tag view
                let tagView = UIView(frame: CGRect(x: 0, y: 0, width: 60, height: 30))
                tagView.layer.cornerRadius = 15
                tagView.layer.masksToBounds = true

                // Change from systemGreen -> tealColor
                tagView.backgroundColor = tealColor

                // If selected, keep it pink (or change if desired)
                if parent.selectedHotelID == hotelID {
                    tagView.backgroundColor = UIColor.systemPink
                }

                tagView.addSubview(priceLabel)
                priceLabel.frame = tagView.bounds

                UIGraphicsBeginImageContextWithOptions(tagView.bounds.size, false, 0.0)
                tagView.layer.render(in: UIGraphicsGetCurrentContext()!)
                let tagImage = UIGraphicsGetImageFromCurrentImageContext()
                UIGraphicsEndImageContext()

                view.image = tagImage
                view.centerOffset = CGPoint(x: 0, y: -view.image!.size.height / 2)
            }

            return view
        }

        func mapView(_ mapView: MKMapView, didSelect view: MKAnnotationView) {
            if let hotelID = view.annotation?.subtitle ?? "",
               let hotel = parent.annotations.first(where: { $0.hotelID == hotelID }) {
                parent.onAnnotationTapped(hotel)
            }
        }
    }
}

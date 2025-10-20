import SwiftUI
import MapKit

struct MapViewUIKit: UIViewRepresentable {
    @Binding var region: MKCoordinateRegion
    var mapType: MKMapType
    var annotationItems: [Hotel]

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator
        mapView.setRegion(region, animated: true)
        mapView.mapType = mapType
        return mapView
    }

    func updateUIView(_ uiView: MKMapView, context: Context) {
        uiView.setRegion(region, animated: true)
        uiView.mapType = mapType
        
        // Remove all existing annotations
        uiView.removeAnnotations(uiView.annotations)
        
        // Add annotations
        let annotations = annotationItems.map { hotel -> MKPointAnnotation in
            let annotation = MKPointAnnotation()
            annotation.title = "\(hotel.refreshRate)"
            annotation.coordinate = CLLocationCoordinate2D(latitude: hotel.hotelLatitude, longitude: hotel.hotelLongitude)
            return annotation
        }
        uiView.addAnnotations(annotations)
    }

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    class Coordinator: NSObject, MKMapViewDelegate {
        var parent: MapViewUIKit

        init(_ parent: MapViewUIKit) {
            self.parent = parent
        }

        func mapView(_ mapView: MKMapView, regionDidChangeAnimated animated: Bool) {
            parent.region = mapView.region
        }
    }
}

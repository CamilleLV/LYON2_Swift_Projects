//
//  LightningImpact.swift
//  TP_3
//
//  Created by Camille Laverie on 19/11/2025.
//

import UIKit
import MapKit

class LightningImpact: NSObject, MKAnnotation {
    
    var coordinate: CLLocationCoordinate2D
    var title: String?
    var subtitle: String?
    
    // Initialiseur pour simplifier la création (optionnel mais recommandé)
    init(coordinate: CLLocationCoordinate2D, title: String, subtitle: String) {
        self.coordinate = coordinate
        self.title = title
        self.subtitle = subtitle
    }
    
}

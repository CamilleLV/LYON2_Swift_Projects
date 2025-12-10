//
//  ViewController.swift
//  TP_3
//
//  Created by Camille Laverie on 19/11/2025.
//

import UIKit
import MapKit

class ViewController: UIViewController, MKMapViewDelegate {
    // le virgule indique que l'élément d'après suit un protocole => les objets sont conformes à ce protocole mai sil faut implémenter les fonctions correspondantes au protocole (le protocole "être" élève il y aura les informations dans ce protocole de savoir écouter par exemple)
    var tabLignes : [String] = []
    
    @IBOutlet weak var maMap: MKMapView!
    
    @IBOutlet weak var monChampTexte: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //AJOUT FINAL POUR QUE LE DELEGATE DE LA MAP C'EST SOI-meme
        maMap.delegate = self
        // Do any additional setup after loading the view.
    }

    @IBAction func chargementDonnees(_ sender: Any) {
        monChampTexte.text = "Chargement données"
        
        miseAjourData(controlleur: self)
        
    }
    
    @IBAction func boutonAnalyser(_ sender: UIBarButtonItem) {
        tabLignes = monChampTexte.text.components(separatedBy: .newlines)
        for i in tabLignes{
            print(i)
            let tabInfos = i.components(separatedBy: " ")
            if tabInfos.count < 4 {
                continue
            }
            
            print("Position : " + tabInfos[3] + ", " + tabInfos[4])
            
            let lat = Double(tabInfos[3])
            let long = Double(tabInfos[4])
            if (lat != nil), (long != nil){
                let coords = CLLocationCoordinate2D(latitude: lat!, longitude: long!)
                let impact = LightningImpact(coordinate: coords,
                                             title: tabInfos[0],
                                             subtitle: tabInfos[4])
                maMap.addAnnotation(impact)
            }
            
        }
        
    }
    
    func mapView(_ mapView: MKMapView, viewFor annotation: any MKAnnotation) -> MKAnnotationView? {
        var resultat = MKAnnotationView ( annotation : annotation , reuseIdentifier : "Lightning")
        resultat.image = UIImage(named: "lightningIconColor0.png")
        return resultat
    }
    
    
}


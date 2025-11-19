//
//  dataTools.swift
//  TP_3
//
//  Created by Camille Laverie on 19/11/2025.
//

import Foundation
import UIKit

func miseAjourData(controlleur: ViewController){
    // A compléter question 2.1 a): Creation URL
    //let url ...
    let url = URL(string: "https://kerautret.github.io/SiteTransfert/lightningData.dat")
    
    var contenuFichier = ""
    
    let task = URLSession.shared.dataTask(with: url!) { [controlleur] data,
        response,
        error in
        if error != nil {
            print(error!.localizedDescription)
        }else{
            DispatchQueue.main.async {
                // A compléter question 2.1 b): construire un String à partir des data
                //                               et l'enregistrer dans contenuFichier
                if let recupData = data {
                    // On tente de convertir les données binaires en String UTF8
                    if let texte = String(data: recupData, encoding: .utf8) {
                        contenuFichier = texte
                    }
                }
                
                // A compléter question 2.1 c): Mettre à jour le champ texte du controlleur
                controlleur.monChampTexte.text = contenuFichier
                                
                
            }
        }
    }
    task.resume()
}



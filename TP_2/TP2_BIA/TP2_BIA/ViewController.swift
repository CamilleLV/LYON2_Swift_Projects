//
//  ViewController.swift
//  TP2_BIA
//
//  Created by Camille Laverie on 17/11/2025.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var monChampSaisie: UITextField!
    @IBOutlet weak var maZoneIndication: UILabel!
    @IBOutlet weak var monChampNbTentativesRestantes: UILabel!
    
    // On garde le nombre aléatoire
    var nombreAleatoireChoisi = Int.random(in: 0...100)
    var nbTentativesStart: Int = 20
    
    override func viewDidLoad() {
        super.viewDidLoad()
        maZoneIndication.text = "Bienvenue, prêt à jouer ?"
        updateTentativesLabel()
    }
    
    @IBAction func jouer(_ sender: Any) {
//        view.backgroundColor = .darkGray
        
        guard let texteSaisi = monChampSaisie.text, let nombreDuChampTexte = Int(texteSaisi) else {
            maZoneIndication.text = "Veuillez entrer un nombre valide."
            return
        }
        
        if nbTentativesStart > 0 {
            
            if nombreDuChampTexte == nombreAleatoireChoisi {
                maZoneIndication.text = "Bravo c'est gagné ! Le nombre était \(nombreAleatoireChoisi)"
                
            } else {
                nbTentativesStart -= 1
                updateTentativesLabel()
                
                if nombreDuChampTexte < nombreAleatoireChoisi {
                    maZoneIndication.text = "C'est plus grand !"
                } else {
                    maZoneIndication.text = "C'est plus petit !"
                }
            }
            
            if nbTentativesStart == 0 && nombreDuChampTexte != nombreAleatoireChoisi {
                maZoneIndication.text = "Perdu ! Le nombre était \(nombreAleatoireChoisi)"
            }
        }
    }
    
    
    @IBAction func rejouer(_ sender: Any) {
        
    }
    
    func updateTentativesLabel() {
        monChampNbTentativesRestantes.text = "Tentatives restantes : \(nbTentativesStart)"
    }

    @IBAction func textFieldDidChange(_ sender: UITextField) {
        // maZoneIndication.text = sender.text
    }
}


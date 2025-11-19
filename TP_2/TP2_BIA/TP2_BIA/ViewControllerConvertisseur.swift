//
//  ViewControllerConvertisseur.swift
//  TP2_BIA
//
//  Created by Camille Laverie on 17/11/2025.
//

import Foundation

import UIKit

class ViewControllerConvertisseur: UIViewController {
    
    @IBOutlet weak var monResultatConversion: UILabel!
    @IBOutlet weak var monChampSaisi: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    @IBAction func convertir(_ sender: UIButton) {
        guard let texteSaisi = monChampSaisi.text, let nombreDuChampTexte = Float(texteSaisi) else {
            monResultatConversion.text = "Veuillez entrer un nombre valide."
            return
        }
        var nombreConverti = nombreDuChampTexte * 1.09
        monResultatConversion.text = "\(nombreConverti)"
        
    }
    
    
}

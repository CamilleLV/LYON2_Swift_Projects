//
//  Etudiant.swift
//  TP_5
//
//  Created by Camille Laverie on 12/12/2025.
//


import UIKit
import Foundation

class Etudiant {
    var nom: String
    var prenom: String
    var formation: String
    var groupeTP: String
    var nomPhoto: String = "photoEtudiant.png"
    var numAbsence: Int = 0

    init(nom: String, prenom: String, formation: String, groupeTP: String) {
        self.nom = nom
        self.prenom = prenom
        self.formation = formation
        self.groupeTP = groupeTP
    }
}

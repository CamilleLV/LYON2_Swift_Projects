//
//  ViewController.swift
//  TP_5
//
//  Created by Camille Laverie on 12/12/2025.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return monTabEtudiant.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "idCelluleEtu", for: indexPath) as! CelluleEtudiant
        
        let etudiant = monTabEtudiant[indexPath.row]
        
        cell.miseAjourCellule(etudiant: etudiant)
        
        if indexPath.row % 2 == 0 {
            cell.backgroundColor = UIColor(red: 0.8, green: 0.9, blue: 1.0, alpha: 1.0) // bleu clair
        } else {
            cell.backgroundColor = UIColor.white // Ou gris clair
        }
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            
            monTabEtudiant.remove(at: indexPath.row)
            monTableView.deleteRows(at: [indexPath], with: .fade)
        }
    }
    
    
    
    @IBOutlet weak var monTableView: UITableView!
    
    var monTabEtudiant: [Etudiant] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        creationTableauEtudiant()
        monTableView.contentInset = .init(top: 1, left: 1, bottom: 1, right: 1)
        // Do any additional setup after loading the view.
    }
    
    func creationTableauEtudiant() {
        monTabEtudiant.append(Etudiant(nom: "Broutier", prenom: "Charlene", formation: "M2", groupeTP: "1"))
        monTabEtudiant.append(Etudiant(nom: "Laverie", prenom: "Camille", formation: "M2", groupeTP: "1"))
        monTabEtudiant.append(Etudiant(nom: "Bouloufa", prenom: "Melissa", formation: "M2", groupeTP: "2"))
        monTabEtudiant.append(Etudiant(nom: "Nessaili", prenom: "Zyad",
            formation: "M2", groupeTP: "2"))
        monTabEtudiant.append(Etudiant(nom: "Pellissier", prenom: "Jeremy", formation: "M2", groupeTP: "2"))
        }
    
    


}


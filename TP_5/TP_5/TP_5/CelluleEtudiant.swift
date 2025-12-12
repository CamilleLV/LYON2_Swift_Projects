//
//  CelluleEtudiant.swift
//  TP_5
//
//  Created by Camille Laverie on 12/12/2025.
//

import UIKit

class CelluleEtudiant: UITableViewCell {

    @IBOutlet weak var imageEtudiant: UIImageView!
    @IBOutlet weak var labelNom: UILabel!
    @IBOutlet weak var labelPrenom: UILabel!
    @IBOutlet weak var labelGroupe: UILabel!
    @IBOutlet weak var labelAbsences: UILabel!
    
    func miseAjourCellule(etudiant: Etudiant) {
        self.labelNom.text = etudiant.nom
        self.labelPrenom.text = etudiant.prenom
        self.labelGroupe.text = etudiant.groupeTP
        self.labelAbsences.text = "\(etudiant.numAbsence)"
        
        self.imageEtudiant.image = UIImage(named: etudiant.nomPhoto)
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
        
    
    

}

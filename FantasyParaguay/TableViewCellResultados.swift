//
//  TableViewCellResultados.swift
//  FantasyParaguay
//
//  Created by Federico Olmedo on 2023-04-11.
//

import UIKit


class TableViewCellResultados: UITableViewCell {
    
    @IBOutlet weak var labelFinal: UILabel!
    @IBOutlet weak var labelFechaPartido: UILabel!
    @IBOutlet weak var team1: UILabel!
    @IBOutlet weak var team1Icon: UIImageView!
    @IBOutlet weak var scoreTeam1: UILabel!
    @IBOutlet weak var team2Score: UILabel!
    @IBOutlet weak var team2Icon: UIImageView!
    @IBOutlet weak var team2: UILabel!
    @IBOutlet weak var buttonMasInfo: UIButton!
    @IBOutlet weak var stackfinal: UIStackView!
    @IBOutlet weak var stackGral: UIStackView!
    override func awakeFromNib() {
        super.awakeFromNib()
       
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        self.stackfinal.layoutMargins = UIEdgeInsets(top: 7, left: 0, bottom: 0, right: 0)
        self.stackfinal.isLayoutMarginsRelativeArrangement = true
        
        self.stackGral.layer.cornerRadius = 10
        
    }
    
    
    /*@IBAction func actionMasInfo(_ sender: UIButton) {
        
        ViewControllerResultados.pasar_pagina(true)
    
    }*/
}

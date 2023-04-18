//
//  TableViewCell.swift
//  FantasyParaguay
//
//  Created by Carlos Rey on 2023-04-04.
//

import UIKit

class TableViewCell: UITableViewCell {

    @IBOutlet weak var nombre: UILabel!
    @IBOutlet weak var puntos: UILabel!
    @IBOutlet weak var tipo: UILabel!
    @IBOutlet weak var unirse: UIButton!
    @IBOutlet weak var ID: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        unirse.layer.borderWidth = 2
        unirse.layer.cornerRadius = 10
        unirse.layer.borderColor = UIColor.systemGreen.cgColor
        ID.isHidden = true
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

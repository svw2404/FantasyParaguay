//
//  TableViewCellMiLiga.swift
//  FantasyParaguay
//
//  Created by Carlos Rey on 2023-04-13.
//

import UIKit

class TableViewCellMiLiga: UITableViewCell {

    @IBOutlet weak var nombreuser: UILabel!
    @IBOutlet weak var puntosuser: UILabel!
    @IBOutlet weak var nombreequipo: UILabel!
    @IBOutlet weak var posicion: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

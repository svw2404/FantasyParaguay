//
//  TableViewCellResultados.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-03-31.
//

import UIKit

class TableViewCellResultados: UITableViewCell {

    @IBOutlet weak var item: UIView!
    
    
    @IBOutlet weak var resultado: UILabel!
    
    @IBOutlet weak var equipo2: UILabel!
    
    

    @IBOutlet weak var equipo1: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

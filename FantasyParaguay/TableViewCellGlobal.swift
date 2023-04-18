//
//  TableViewCellGlobal.swift
//  FantasyParaguay
//
//  Created by Carlos Rey on 2023-04-07.
//

import UIKit

class TableViewCellGlobal: UITableViewCell {

    @IBOutlet weak var Liganame: UILabel!
    @IBOutlet weak var Playername: UILabel!
    @IBOutlet weak var Posicion: UILabel!
    @IBOutlet weak var TotalPuntos: UILabel!
    var contador = 0
    override func awakeFromNib() {
        super.awakeFromNib()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

    }
    
}

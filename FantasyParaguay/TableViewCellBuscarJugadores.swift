//
//  TableViewCellBuscarJugadores.swift
//  FantasyParaguay
//
//  Created by Santiago Nuñez on 2023-04-11.
//

import UIKit

class TableViewCellBuscarJugadores: UITableViewCell {
    @IBOutlet weak var lblNombreJugador: UILabel!
    @IBOutlet weak var lblPosicion: UILabel!
    @IBOutlet weak var lblPrecio: UILabel!
    @IBOutlet weak var lblPuntos: UILabel!
    @IBOutlet weak var imageLogo: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}

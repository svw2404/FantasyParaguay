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
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func actionMasInfo(_ sender: UIButton) {
    }
}

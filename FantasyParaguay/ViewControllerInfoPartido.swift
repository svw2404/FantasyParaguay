//
//  ViewControllerInfoPartido.swift
//  FantasyParaguay
//
//  Created by Mauricio Aguero on 2023-04-11.
//

import UIKit

class ViewControllerInfoPartido: UIViewController {

    var data_info = [Info]()
    
    @IBOutlet weak var fecha: UILabel!
    
    @IBOutlet weak var categoria: UILabel!
    
    @IBOutlet weak var team1: UILabel!
    
    @IBOutlet weak var team2: UILabel!
    
    @IBOutlet weak var score_team1: UILabel!
    
    @IBOutlet weak var score_team2: UILabel!
    
    @IBOutlet weak var posesion_local: UILabel!
    
    @IBOutlet weak var posesion_visitante: UILabel!
    
    @IBOutlet weak var asistencias_local: UILabel!
    
    @IBOutlet weak var asistencias_visitante: UILabel!
    
    @IBOutlet weak var amarillas_local: UILabel!
    
    @IBOutlet weak var amarillas_visitante: UILabel!
    
    @IBOutlet weak var rojas_local: UILabel!
    
    @IBOutlet weak var rojas_visitante: UILabel!
    
    @IBOutlet weak var faltas_local: UILabel!
    
    @IBOutlet weak var faltas_visitante: UILabel!
    
    @IBOutlet weak var offsides_local: UILabel!
    
    @IBOutlet weak var offsides_visitante: UILabel!
    
    @IBOutlet weak var pases_local: UILabel!
    
    @IBOutlet weak var pases_visitante: UILabel!
    
    @IBOutlet weak var centros_local: UILabel!
    
    @IBOutlet weak var centros_visitante: UILabel!
    
    @IBOutlet weak var corners_local: UILabel!
    
    @IBOutlet weak var corners_visitante: UILabel!
    
    @IBOutlet weak var tiroslibres_local: UILabel!
    
    @IBOutlet weak var tiroslibres_visitante: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        ApiServiceImplementation().getInfoPartido{Result in
            self.data_info = Result
        }
        
        
        //igualar labels con campos de data_info
        
        
    }
    

    
}

//
//  ViewControllerResultados.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import UIKit

class ViewControllerResultados: UIViewController {
    var data = [Jugadores]()
    override func viewDidLoad() {
        super.viewDidLoad()
        
        ApiServiceImplementation().getJugadores(){ Result in
            self.data = Result
            // Do any additional setup after loading the view.
        }
        
        
    }
}

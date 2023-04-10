//
//  ViewControllerInfoJuego.swift
//  FantasyParaguay
//
//  Created by Santiago Nuñez on 2023-03-31.
//

import UIKit

class ViewControllerInfoJuego: UIViewController {
    @IBOutlet weak var stackViewInformacion: UIStackView!
    override func viewDidLoad() {
        super.viewDidLoad()
        stackViewInformacion.layoutMargins = UIEdgeInsets(top: 0, left: 5, bottom: 0, right: 5)
        stackViewInformacion.isLayoutMarginsRelativeArrangement = true
        print("Ingreso a la pantalla de Informacion")
    }
}

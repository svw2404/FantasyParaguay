//
//  ViewControllerLigas.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-04.
//

import UIKit

class ViewControllerLigas: UIViewController {

    @IBOutlet weak var irmiliga: UIButton!
    @IBOutlet weak var irligaglobal: UIButton!
    @IBOutlet weak var titulomiliga: UILabel!
    @IBOutlet weak var tituloligaglobal: UILabel!
    @IBOutlet weak var unirsebtn: UIButton!
    @IBOutlet weak var crearbtn: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        if UserDefaultManager.getToken() == ""{

            self.performSegue(withIdentifier: "irPerfil2", sender: self)
        }
        irmiliga.layer.borderWidth = 2
        irligaglobal.layer.borderWidth = 2
        irmiliga.layer.borderColor = UIColor.systemGreen.cgColor
        irligaglobal.layer.borderColor = UIColor.systemGreen.cgColor
        irmiliga.layer.cornerRadius = 10
        irligaglobal.layer.cornerRadius = 10
        unirsebtn.layer.borderWidth = 2
        unirsebtn.layer.cornerRadius = 10
        unirsebtn.layer.borderColor = UIColor.systemGreen.cgColor
        crearbtn.layer.cornerRadius = 10
        crearbtn.layer.borderWidth = 2
        crearbtn.layer.borderColor = UIColor.systemGreen.cgColor
    }
    

}

//
//  ViewControllerPerfil.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import UIKit

class ViewControllerPerfil: UIViewController {

    @IBOutlet weak var btnRegistrarse: UIButton!
    @IBOutlet weak var btnLogin: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func actionBtnRegistrarse(_ sender: Any) {
        let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerRegistro") as! ViewControllerRegistro
        self.navigationController?.pushViewController(storyboard, animated: true)
    }
    
    @IBAction func actionBtnLogin(_ sender: Any) {
        let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerLogin") as! ViewControllerLogin
        self.navigationController?.pushViewController(storyboard, animated: true)
//        self.performSegue(withIdentifier: ViewControllerLogin, sender: self)
    }
    
}

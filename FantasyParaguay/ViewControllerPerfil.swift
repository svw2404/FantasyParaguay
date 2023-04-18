//
//  ViewControllerPerfil.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import UIKit

class ViewControllerPerfil: UIViewController {
    // Índice del Navigation Item a deshabilitar
    static var itemPlantilla = 1
    static var itemLigas = 2
    static var itembar: [UITabBarItem]? = nil
    @IBOutlet weak var btnRegistrarse: UIButton!
    @IBOutlet weak var btnLogin: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        ViewControllerPerfil.itembar = tabBarController?.tabBar.items
        if UserDefaultManager.getToken() == ""{
              // Deshabilitar el Navigation Item
            ViewControllerPerfil.itembar?[ViewControllerPerfil.itemPlantilla].isEnabled = false
            ViewControllerPerfil.itembar?[ViewControllerPerfil.itemLigas].isEnabled = false
        }
        else{
            ViewControllerPerfil.itembar?[ViewControllerPerfil.itemPlantilla].isEnabled = true
            ViewControllerPerfil.itembar?[ViewControllerPerfil.itemLigas].isEnabled = true
            
        }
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

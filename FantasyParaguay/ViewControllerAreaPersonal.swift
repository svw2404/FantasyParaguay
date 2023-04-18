//
//  ViewControllerAreaPersonal.swift
//  FantasyParaguay
//
//  Created by Federico Olmedo on 2023-03-31.
//

import UIKit

class ViewControllerAreaPersonal: UIViewController {
    
    @IBOutlet weak var labelFantasyCoins: UILabel!
    @IBOutlet weak var labelMiEquipo: UILabel!
    @IBOutlet weak var labelInicioTemp: UILabel!
    @IBOutlet weak var labelRanking: UILabel!
    @IBOutlet weak var buttonCerrarSes: UIButton!
    @IBOutlet weak var navgBar: UINavigationItem!
    override func viewDidLoad() {
        super.viewDidLoad()
        navgBar.hidesBackButton = true

        // Do any additional setup after loading the view.
    }

    @IBAction func actionCerrarSes(_ sender: Any) {
        UserDefaultManager.setToken("")
        ViewControllerPerfil.itembar?[ViewControllerPerfil.itemPlantilla].isEnabled = false
        ViewControllerPerfil.itembar?[ViewControllerPerfil.itemLigas].isEnabled = false
        let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerLogin") as! ViewControllerLogin
        self.navigationController?.pushViewController(storyboard, animated: true)
    }

}

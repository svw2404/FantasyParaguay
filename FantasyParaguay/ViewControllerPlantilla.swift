//
//  ViewControllerPlantilla.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-03-30.
//

import UIKit

class ViewControllerPlantilla: UIViewController {
    
    @IBOutlet weak var fondo: UIImageView!
    @IBOutlet weak var moreInfo: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let screenSize: CGRect = UIScreen.main.bounds
        fondo.frame = CGRect(x: 0, y: 0, width: screenSize.width, height: screenSize.height)
    }
    
    
    @IBAction func PantallaInfo(_ sender: UIButton) {
        self.performSegue(withIdentifier: "info", sender: self)
    }
    


}

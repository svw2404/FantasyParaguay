//
//  ViewControllerPlantilla.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-03-30.
//

import UIKit

class ViewControllerPlantilla: UIViewController {

    @IBOutlet weak var fondo: UIImageView!
    override func viewDidLoad() {
        super.viewDidLoad()
        print("hola2")
        
        let screenSize: CGRect = UIScreen.main.bounds
        fondo.frame = CGRect(x: 0, y: 0, width: screenSize.width, height: screenSize.height)
    }
    


}

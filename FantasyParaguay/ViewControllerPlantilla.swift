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
        self.fondo.transform = CGAffineTransform(rotationAngle: CGFloat(Double.pi/2))
        
        
        let widthValue = Int(width) ?? 381
        let heightValue = Int(height) ?? 492
                    
        let scaledImage: UIImage = imageValue(with: image, scaledTo: CGSize(width: widthValue, height: heightValue))
        
        self.image.image = scaledImage
    }
    


}

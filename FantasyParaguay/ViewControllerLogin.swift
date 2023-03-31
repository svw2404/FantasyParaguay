//
//  ViewControllerLogin.swift
//  FantasyParaguay
//
//  Created by Federico Olmedo on 2023-03-31.
//

import UIKit

class ViewControllerLogin: UIViewController {
    
    var iconito = UIImageView()
    var iconClick: Bool = false


    @IBOutlet weak var loginCorreo: UITextField!
    @IBOutlet weak var loginContra: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        loginContra.isSecureTextEntry = true
        iconito.image = UIImage(named: "ojitocerrado")
        
        let contentView = UIView()
        contentView.addSubview(iconito)
        contentView.frame = CGRect(x: 0, y: 0, width: UIImage(named: "ojitocerrado")!.size.width, height: UIImage(named: "ojitocerrado")!.size.height)
        iconito.frame = CGRect(x: -10, y: 0, width: UIImage(named: "ojitocerrado")!.size.width, height: UIImage(named: "ojitocerrado")!.size.height)
        loginContra.rightView = contentView
        loginContra.rightViewMode = .always
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped(tapGestureRecognizer:)))
        loginContra.isUserInteractionEnabled = true
        loginContra.addGestureRecognizer(tapGestureRecognizer)
    }
    
    @objc func imageTapped(tapGestureRecognizer: UITapGestureRecognizer){
        let tappedImage = tapGestureRecognizer.view as! UIImageView
        if iconClick{
            iconClick = false
            tappedImage.image = UIImage(named: "ojitoabierto")
            loginContra.isSecureTextEntry = false
        }else {
            iconClick = true
            tappedImage.image = UIImage(named: "ojitocerrado")
            loginContra.isSecureTextEntry = true
        }

    }


}

//
//  ViewControllerRecuperarContra.swift
//  FantasyParaguay
//
//  Created by Federico Olmedo on 2023-04-03.
//

import UIKit

class ViewControllerRecuperarContra: UIViewController {

    @IBOutlet weak var textFieldCel: UITextField!
    @IBOutlet weak var labelCelIncorrecto: UILabel!
    @IBOutlet weak var textFieldContraNueva: UITextField!
    @IBOutlet weak var labelContraIncorrecta: UILabel!
    @IBOutlet weak var textFieldConfirContra: UITextField!
    @IBOutlet weak var labelConfirIncorrecta: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()

    }

    @IBAction func actionBtnConfirmar(_ sender: Any) {
        let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerLogin") as! ViewControllerLogin
        self.navigationController?.pushViewController(storyboard, animated: true)
    }
    
    @IBAction func actionNumCel(_ sender: Any) {
        if let nroCel = textFieldCel.text{
            if let mensajeError = nroCelInvalido(nroCel){
                labelCelIncorrecto.text = mensajeError
                labelCelIncorrecto.isHidden = false
            }
        }else{
            labelCelIncorrecto.isHidden = true
        }
    }
    
    func nroCelInvalido(_ value: String) -> String?{
        let set = CharacterSet(charactersIn: value)
        if !CharacterSet.decimalDigits.isSuperset(of: set){
            return "Debe contener solo números"
        }
        
        if value.count != 10{
            return "Debe contener por lo menos 10 números"
        }
        return nil
    }
    
    @IBAction func actionContraNueva(_ sender: Any) {
    }
    
    @IBAction func actionConfirContra(_ sender: Any) {
    }
    
}

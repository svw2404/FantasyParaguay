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
    @IBOutlet weak var btnConfirmar: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        resetCampos()
        checkFormaValida()

    }
    func resetCampos(){
        btnConfirmar.isEnabled = false

        labelCelIncorrecto.isHidden = false
        labelContraIncorrecta.isHidden = false
        labelConfirIncorrecta.isHidden = false

        labelCelIncorrecto.text = " "
        labelContraIncorrecta.text = " "
        labelConfirIncorrecta.text = " "

        textFieldCel.text = ""
        textFieldContraNueva.text = ""
        textFieldConfirContra.text = ""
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
            else{
                labelCelIncorrecto.isHidden = true
            }
        }
        checkFormaValida()
    }
    
    
    func nroCelInvalido(_ value: String) -> String?{
        let set = CharacterSet(charactersIn: value)
        let celularPattern = #"09([6-9])([0-9]{7})"#
        let predicate = NSPredicate(format: "SELF MATCHES %@", celularPattern)
        if !predicate.evaluate(with: value){
            return "Número de telefono invalido"
        }
        if !CharacterSet.decimalDigits.isSuperset(of: set){
            return "Debe contener solo números"
        }
        
        if value.count < 10{
            return "Debe contener por lo menos 10 números"
        }
        
        if value.count > 10{
            return "Número Inválido"
        }
        return nil
    }
    
    @IBAction func actionNuevaContra(_ sender: Any) {
        if let contra = textFieldContraNueva.text{
            if let mensajeError = contraInvalida(contra){
                labelContraIncorrecta.text = mensajeError
                labelContraIncorrecta.isHidden = false
            }
            else{
                labelContraIncorrecta.isHidden = true
            }
        }
       checkFormaValida()
    }
    
    
    @IBAction func actionConfirContra(_ sender: Any) {
        if let contra = textFieldConfirContra.text{
            if let mensajeError = contraInvalida(contra){
                labelConfirIncorrecta.text = mensajeError
                labelConfirIncorrecta.isHidden = false
            }
            else{
                labelConfirIncorrecta.isHidden = true
            }
        }
       checkFormaValida()
    }
    
    func contraInvalida(_ value: String) -> String?{
        if value.count < 4{
            return "Contraseña muy corta"
        }
        if contieneDigitos(value){
            return "Debe contener por lo menos un numero"
        }
        return nil
    }
    
    func contieneDigitos(_ value: String) -> Bool{
        let contraRegex = ".*[0-9]+.*"
        let predicate = NSPredicate(format: "SELF MATCHES %@", contraRegex)
        return !predicate.evaluate(with: value)
    }
    
    func checkFormaValida(){
        if labelCelIncorrecto.isHidden && labelContraIncorrecta.isHidden && labelConfirIncorrecta.isHidden{
            btnConfirmar.isEnabled = true
        }
        else{
            btnConfirmar.isEnabled = false 
        }
    }
    
    @IBAction func ToggleVistaNuevaContra(_ sender: UIButton) {
        if textFieldContraNueva.isSecureTextEntry{
            textFieldContraNueva.isSecureTextEntry = false
            sender.setTitle("Ocultar", for: .normal)
        }
        else{
            sender.setTitle("Mostrar", for: .normal)
        }
    }
    
    @IBAction func ToggleVistaConfirContra(_ sender: UIButton) {
        if textFieldConfirContra.isSecureTextEntry{
            textFieldConfirContra.isSecureTextEntry = false
            sender.setTitle("Ocultar", for: .normal)
        }
        else{
            sender.setTitle("Mostrar", for: .normal)
        }
    }
}

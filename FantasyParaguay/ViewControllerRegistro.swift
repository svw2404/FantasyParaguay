//
//  ViewControllerRegistro.swift
//  FantasyParaguay
//
//  Created by Mauricio Aguero on 2023-03-31.
//

import UIKit

class ViewControllerRegistro: UIViewController {

    @IBOutlet weak var emailTextField: UITextField!
    
    @IBOutlet weak var contraTextField: UITextField!
    
    @IBOutlet weak var numeroTextField: UITextField!
    
    @IBOutlet weak var contraError: UILabel!
    
    
    @IBOutlet weak var numeroError: UILabel!
    
    @IBOutlet weak var mailError: UILabel!
    
    @IBOutlet weak var registrarseBoton: UIButton!
    override func viewDidLoad() {
        super.viewDidLoad()
        resetForm()
    }
    func resetForm(){
        registrarseBoton.isEnabled = false
        mailError.isHidden = false
        contraError.isHidden = false
        numeroError.isHidden = false
        
        mailError.text = "Obligatorio"
        numeroError.text = "Obligatorio"
        contraError.text = "Obligatorio"
        
        emailTextField.text = ""
        numeroTextField.text = ""
        numeroTextField.text = ""
        
    
    }
    
    @IBAction func emailChange(_ sender: Any) {
        if let mail = emailTextField.text{
            if let mensajeDeError = mailInvalido(mail){
                mailError.text = mensajeDeError
                mailError.isHidden = false
            }
            else{
                mailError.isHidden = true
            }
        }
        checkForValid()
        }
    func mailInvalido(_ value: String) -> String?{
        let regularExpresion = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", regularExpresion)
        if !predicate.evaluate(with: value){
            return "Dirección de E-Mail invalido"
        }
        return nil
    }
    
    @IBAction func contraChange(_ sender: Any) {
        checkForValid()
    }
    @IBAction func numeroChange(_ sender: Any) {
        if let numeroTelefono = numeroTextField.text{
            if let mensajeError = numeroTelefonoInvalido(numeroTelefono){
                numeroError.text = mensajeError
                numeroError.isHidden = false
            }
            else{
                numeroError.isHidden = true
            }
        }
        checkForValid()
    }
    func numeroTelefonoInvalido(_ value: String) -> String? {
        let set = CharacterSet(charactersIn: value)
        if !CharacterSet.decimalDigits.isSuperset(of: set){
            return "El numero de telefono debe contener solo digitos"
        }
        if value.count != 10 {
            return "El numero ingresado debe tener 10 digitos"
        }
        return nil
    }
    func checkForValid(){
        if mailError.isHidden && contraError.isHidden && numeroError.isHidden{
            registrarseBoton.isEnabled = true
        }
        else{
            registrarseBoton.isEnabled = false
        }
    }
    
    @IBAction func registrarseAccion(_ sender: Any) {
   
        resetForm()
    }
}

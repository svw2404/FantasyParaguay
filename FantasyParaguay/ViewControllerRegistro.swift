//
//  ViewControllerRegistro.swift
//  FantasyParaguay
//
//  Created by Mauricio Aguero on 2023-03-31.
//

import UIKit
import Foundation
import Lottie	

class ViewControllerRegistro: UIViewController {
    func contrasenaIncorrecta(_ string: String){
        
            self.loadView()
        self.mailError.text = ""
        self.numeroError.text = ""
        self.contraError.text = ""
        self.fechaError.text = ""
//        apellidoError.text = ""
        self.nombreError.text = ""
        self.generoError.text = ""
        pickerView.delegate = self
        pickerView.dataSource = self
        generoTextField.inputView = pickerView
        generoTextField.textAlignment = .left
        
        NacDatePicker()
            self.toastError(message: string, font: .systemFont(ofSize: 12.0))
            //let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerLogin") as! ViewControllerLogin
            //self.navigationController?.pushViewController(storyboard, animated: true)
        
    }
    func toastError(message : String, font: UIFont) {
            let toastLabel = UILabel(frame: CGRect(x: self.view.frame.size.width/2 - 75, y: self.view.frame.size.height-130, width: 150, height: 35))
            toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.6)
            toastLabel.textColor = UIColor.white
            toastLabel.font = font
            toastLabel.textAlignment = .center;
            toastLabel.text = message
            toastLabel.alpha = 1.0
            toastLabel.layer.cornerRadius = 10;
            toastLabel.clipsToBounds  =  true
            self.view.addSubview(toastLabel)
            UIView.animate(withDuration: 1, delay: 0.8, options: .curveEaseOut, animations: {
                 toastLabel.alpha = 0.0
            }, completion: {(isCompleted) in
                toastLabel.removeFromSuperview()
            })
        }
    
    var data_registro: RegistroResponse? = nil
    var token: String? = nil
    private var animationView: LottieAnimationView!
    
    @IBOutlet weak var nombreTextField: UITextField!
    
//    @IBOutlet weak var apellidosTextField: UITextField!
//
    @IBOutlet weak var emailTextField: UITextField!
    
    @IBOutlet weak var contraTextField: UITextField!
    
    @IBOutlet weak var numeroTextField: UITextField!
    
    @IBOutlet weak var contraError: UILabel!
    
//    @IBOutlet weak var apellidoError: UILabel!
    
    @IBOutlet weak var nombreError: UILabel!
    
    @IBOutlet weak var numeroError: UILabel!
    
    @IBOutlet weak var mailError: UILabel!
    
    @IBOutlet weak var generoError: UILabel!
    
    @IBOutlet weak var fechaError: UILabel!
    
    @IBOutlet weak var registrarseBoton: UIButton!
    @IBOutlet weak var generoTextField: UITextField!
    @IBOutlet weak var fechaTextField: UITextField!
    @IBOutlet weak var toggleVista: UIButton!
    let sexo = ["Masculino","Femenino"]
    
    func sexo(_ data: String) -> String{
        if data == "Masculino"{
            return "hombre"
        }
        else{
            return "mujer"
        }
    }
    var pickerView = UIPickerView()
    override func viewDidLoad() {
        super.viewDidLoad()
        
   
        resetForm()
        checkForValid()
//        registrarseBoton.isEnabled = true
        
        pickerView.delegate = self
        pickerView.dataSource = self
        generoTextField.inputView = pickerView
        generoTextField.textAlignment = .left
        
        NacDatePicker()
        
    }
    func setupAnimationView(){
        animationView = .init(name: "99833-edupia-loading")
        animationView.frame = view.frame
        animationView.contentMode = .scaleAspectFit
        animationView.animationSpeed = 1.0
        view.addSubview(animationView)
        animationView.play()
    }
    
    func resetForm(){
        registrarseBoton.isEnabled = true
        mailError.isHidden = false
        contraError.isHidden = false
        numeroError.isHidden = false
        fechaError.isHidden = false
//        apellidoError.isHidden = false
        nombreError.isHidden = false
        generoError.isHidden = false
        
        
        mailError.text = ""
        numeroError.text = ""
        contraError.text = ""
        fechaError.text = ""
//        apellidoError.text = ""
        nombreError.text = ""
        generoError.text = ""
        
        
        
        
        emailTextField.text = ""
        numeroTextField.text = ""
        numeroTextField.text = ""
        nombreTextField.text = ""
//        apellidosTextField.text = ""
        generoTextField.text = ""
        fechaTextField.text = ""
        
        
        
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
    
    func NacDatePicker(){
        let datePicker = UIDatePicker()
        _ = #"^(0?[1-9]|[12][0-9]|3[01])/(0?[1-9]|1[0-2])/(19|20)\d{2}$"#
        datePicker.maximumDate = Optional(Date())
        
        datePicker.datePickerMode = .date
        datePicker.addTarget(self, action: #selector(dateChangeDate(datePicker:)), for: UIControl.Event.valueChanged)
        datePicker.frame.size = CGSize(width: 0, height: 300)
        datePicker.preferredDatePickerStyle = .wheels
        
        
        fechaTextField.inputView = datePicker
        
        fechaTextField.text = ""
    }
    
    @objc func dateChangeDate(datePicker: UIDatePicker){
        fechaTextField.text = formatDate(date: datePicker.date)
        fechaTextField.sendActions(for: .editingChanged)
    }
    
    func formatDate(date: Foundation.Date) -> String{
        let formatter = DateFormatter()
        formatter.dateFormat = "dd-MM-yyyy"
        return formatter.string(from: date)
    }
    
    func fechaInvalida(_ value: String) -> String?{
        let regexFecha = "^\\d{2}-\\d{2}-\\d{4}$"

        let predicate = NSPredicate(format: "SELF MATCHES %@", regexFecha)
        if !predicate.evaluate(with: value){
            return "La fecha ingresada es invalida."
        }
        else{
            return nil
        }
    }
    func generoInvalido(_ value: String) -> String?{
        print("TEXTO GENERO")
        print(generoTextField.text == "")
        if generoTextField.text == ""{
            return "Seleccione una de las opciones."
        }
        else{
            return nil
        }
    }
    
    @IBAction func generoChange(_ sender: Any) {
    
    
        if let genero = generoTextField.text{
            if let mensajeDeError = generoInvalido(genero){
                generoError.text = mensajeDeError
                generoError.isHidden = false
            }
            else{
                generoError.isHidden = true
            }
        }
        checkForValid()
    }
    
    
    // Verifica que se haya seleccionado una opción del UIPickerView
//    if let selectedOption = textField.text, predicate.evaluate(with: selectedOption) {
//        // Se ha seleccionado una opción válida
//    } else {
//        // No se ha seleccionado una opción válida
//    }

        @IBAction func fechaChange(_ sender: Any) {
            
            if let fecha = fechaTextField.text{
                if let mensajeDeError = fechaInvalida(fecha){
                    fechaError.text = mensajeDeError
                    fechaError.isHidden = false
                }
                else{
                    fechaError.isHidden = true
                }
            }
            checkForValid()
        }
        
        
        func mailInvalido(_ value: String) -> String?{
            let regularExpresion = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{3,64}"
            let predicate = NSPredicate(format: "SELF MATCHES %@", regularExpresion)
            if !predicate.evaluate(with: value){
                return "Dirección de E-Mail invalido"
            }
            return nil
        }
        
        @IBAction func contraChange(_ sender: Any) {
            if let contrasena = contraTextField.text{
                if let mensajeDeError = contraInvalida(contrasena){
                    contraError.text = mensajeDeError
                    contraError.isHidden = false
                }
                else{
                    contraError.isHidden = true
                }
            }
            checkForValid()
        }
    func contraInvalida(_ value: String) -> String?{
        if value.count < 8{
            return "La contraseña debe contener por lo menos 8 digitos"
        }
        if containDigit(value){
            return "La contraseña debe contener por lo menos 1 número"
        }
        if containLowerCase(value){
            return "La contraseña debe contener por lo menos una letra minuscula"
        }
        if containUpperCase(value){
            return "La contraseña debe contener por lo menos una letra mayuscula"
        }
        return nil
    }
    func containDigit(_ value: String )-> Bool{
        let regularExpresion = ".*[0-9]+.*"
        let predicate = NSPredicate(format: "SELF MATCHES %@", regularExpresion)
        return !predicate.evaluate(with: value)
    }
    func containLowerCase(_ value: String )-> Bool{
        let regularExpresion = ".*[a-z]+.*"
        let predicate = NSPredicate(format: "SELF MATCHES %@", regularExpresion)
        return !predicate.evaluate(with: value)
    }
    func containUpperCase(_ value: String )-> Bool{
        let regularExpresion = ".*[A-Z]+.*"
        let predicate = NSPredicate(format: "SELF MATCHES %@", regularExpresion)
        return !predicate.evaluate(with: value)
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
            let celularPattern = #"09([6-9])([0-9]{7})"#
            let predicate = NSPredicate(format: "SELF MATCHES %@", celularPattern)
            if !predicate.evaluate(with: value){
                return "Nummero de telefono invalido"
            }
            return nil
        }
        
        func nombreInvalido(_ value: String) -> String? {
            let nombre = "^[a-zA-ZñÑáéíóúÁÉÍÓÚüÜ\\s]+$"
//            #"([A-z]{1,})|([A-z]{1,})([ ]([A-z]{1,})){1,}"#
            let predicate = NSPredicate(format: "SELF MATCHES %@", nombre)
            if !predicate.evaluate(with: value){
                return "El nombre que ingreso no es valido"
            }
            return nil
        }
        
        @IBAction func nombreChanged(_ sender: UITextField) {
            if let nombre = nombreTextField.text{
                if let mensajeError = nombreInvalido(nombre){
                    nombreError.text = mensajeError
                    nombreError.isHidden = false
                }
                else{
                    nombreError.isHidden = true
                }
            }
            checkForValid()
        }
        
//        func apellidoInvalido(_ value: String) -> String? {
//            let apellido = "^[a-zA-ZñÑáéíóúÁÉÍÓÚüÜ\\s]+$"
//            let predicate = NSPredicate(format: "SELF MATCHES %@", apellido)
//            if !predicate.evaluate(with: value){
//                return "El apellido que ingreso no es valido"
//            }
//            return nil
//        }
        
//        @IBAction func apellidoChanged(_ sender: UITextField) {
//            if let apellido = apellidosTextField.text{
//                if let mensajeError = apellidoInvalido(apellido){
//                    apellidoError.text = mensajeError
//                    apellidoError.isHidden = false
//                }
//                else{
//                    apellidoError.isHidden = true
//                }
//            }
//            checkForValid()
//        }
        
        func checkForValid(){
            print("ERROR")
            print(generoError.isHidden)
            
            if mailError.isHidden && contraError.isHidden && numeroError.isHidden&&nombreError.isHidden&&generoError.isHidden&&fechaError.isHidden
            {
                registrarseBoton.isEnabled = true
            }
            else{
                registrarseBoton.isEnabled = false
            }
        }
        
        @IBAction func registrarseAccion(_ sender: Any) {
            
            //            resetForm()
            
            let registro = Registro(email: emailTextField.text!, password: contraTextField.text!, genero: sexo(generoTextField.text!), fecha_nacimiento: convertirFecha(from: fechaTextField.text!)!, nro_telefono: numeroTextField.text!, full_name: nombreTextField.text!)
            
            ApiServiceImplementation().enviarRegistro(registro: registro) { result in
                switch result {
                case .success(let response):
                    self.data_registro = response
                    self.token = self.data_registro?.token
                    print(self.data_registro!)
                    print(self.token)
                    if self.token != nil{
                        UserDefaultManager.setToken(self.token)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                        self.resetForm()
                        //      self.checkFormaValida()
                        let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerAreaPersonal") as! ViewControllerAreaPersonal
                        self.navigationController?.pushViewController(storyboard, animated: true)
                        }
                    }
                case .failure(let error):
                    print("Error fetching data: \(error.localizedDescription)")
                    self.contrasenaIncorrecta("Usuario ya existente")
                    
                    //self.contrasenaIncorrecta("Error de conexión")
                    self.registrarseBoton.isEnabled = true
                
                }
            }

            //cambio
            
            
            
        }
    
    
    func convertirFecha(from dateString: String) -> String? {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd-MM-yyyy"
        guard let date = dateFormatter.date(from: dateString) else {
            return nil
        }
        dateFormatter.dateFormat = "yyyy-MM-dd"
        return dateFormatter.string(from: date)
    }

    
    
    @IBAction func toggleVistaAction(_ sender: UIButton) {
        if contraTextField.isSecureTextEntry{
            contraTextField.isSecureTextEntry = false
            sender.setTitle("Ocultar", for: .normal)
        }
        else{
            contraTextField.isSecureTextEntry = true
            sender.setTitle("Mostrar", for: .normal)
        }
    }
}
    
    extension ViewControllerRegistro: UIPickerViewDelegate, UIPickerViewDataSource{
        
        func ejecutar_lotti(){
            setupAnimationView()
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerAreaPersonal") as! ViewControllerAreaPersonal
            self.navigationController?.pushViewController(storyboard, animated: true)
            }
        }
        
        
        func numberOfComponents(in pickerView: UIPickerView) -> Int {
            return 1
        }
        
        func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
            return sexo.count
        }
        
        func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
            return sexo [row]
        }
        
        func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
            generoTextField.text = sexo[row]
            generoTextField.resignFirstResponder()
            print(generoTextField.text)
        }
    }


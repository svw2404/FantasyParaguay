//
//  ViewControllerLogin.swift
//  FantasyParaguay
//
//  Created by Federico Olmedo on 2023-03-31.
//

import UIKit
import Lottie

class ViewControllerLogin: UIViewController {
    var token: String? = ""
    var message = ""
    var toastLabel: UILabel!
    func contrasenaIncorrecta(_ string: String){
        
            self.loadView()
            self.labelContraInvalida.isHidden = true
            self.labelCorreoInvalido.isHidden = true
            self.toastError(message: string, font: .systemFont(ofSize: 12.0))
            //let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerLogin") as! ViewControllerLogin
            //self.navigationController?.pushViewController(storyboard, animated: true)
        
    }
    
    
    
    
//TOAST ERROR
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
    
    //svw2404@gmail.com
    //Olimpia_1819
//TOAST ERROR
    
//    var iconito = UIImageView()
//    var iconClick: Bool = false
    var isTextSecure = true
    var animationView: LottieAnimationView!
    var data_login: LoginResponse? = nil
    @IBOutlet weak var loginCorreo: UITextField!
    @IBOutlet weak var loginContra: UITextField!
    @IBOutlet weak var labelCorreoInvalido: UILabel!
    @IBOutlet weak var labelContraInvalida: UILabel!
    @IBOutlet weak var btnLogin: UIButton!
    @IBOutlet weak var btnOlvidasteContra: UIButton!
    @IBOutlet weak var toggleContraOutlet: UIButton!
    func setupAnimationView(){
        let screenSize = UIScreen.main.bounds.size
                animationView = .init(name: "99833-edupia-loading")
//                animationView.frame = view.frame
                animationView.contentMode = .scaleAspectFit
   //             animationView.loopMode = .loop
                animationView.animationSpeed = 1.0
                view.addSubview(animationView)
                animationView.play()
        animationView.frame = CGRect(x: 0, y: 0, width: 200, height: 200)
        let centerX = screenSize.width/2 - animationView.frame.width/2
        let centerY = screenSize.height/2 - animationView.frame.height/2
        animationView.frame.origin = CGPoint(x: centerX, y: centerY)
                
            }
    override func viewDidLoad() {
        super.viewDidLoad()
        
        showToast(message: message)
        resetCampos()
        checkFormaValida()
        
        func showToast(message : String) {
                toastLabel = UILabel()
                toastLabel.translatesAutoresizingMaskIntoConstraints = false
                toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.6)
                toastLabel.textColor = UIColor.white
                toastLabel.textAlignment = .center
                toastLabel.font = UIFont(name: "Montserrat-Light", size: 12.0)
                toastLabel.text = message
                toastLabel.alpha = 1.0
                toastLabel.layer.cornerRadius = 10;
                toastLabel.clipsToBounds  =  true
                self.view.addSubview(toastLabel)
                
                let centerX = NSLayoutConstraint(item: toastLabel, attribute: .centerX, relatedBy: .equal, toItem: self.view, attribute: .centerX, multiplier: 1.0, constant: 0)
                let centerY = NSLayoutConstraint(item: toastLabel, attribute: .centerY, relatedBy: .equal, toItem: self.view, attribute: .centerY, multiplier: 1.0, constant: 0)
                let width = NSLayoutConstraint(item: toastLabel, attribute: .width, relatedBy: .lessThanOrEqual, toItem: self.view, attribute: .width, multiplier: 0.8, constant: 0)
                let height = NSLayoutConstraint(item: toastLabel, attribute: .height, relatedBy: .equal, toItem: nil, attribute: .notAnAttribute, multiplier: 1.0, constant: 35)
                self.view.addConstraints([centerX, centerY, width, height])
                
            
            
            }
//        INICIO OJITOS CERRADOS Y ABIERTOS CONTRASENA
//        loginContra.isSecureTextEntry = true
//        iconito.image = UIImage(named: "ojitocerrado")
//
//        let contentView = UIView()
//        contentView.addSubview(iconito)
//        contentView.frame = CGRect(x: 0, y: 0, width: UIImage(named: "ojitocerrado")!.size.width, height: UIImage(named: "ojitocerrado")!.size.height)
//        iconito.frame = CGRect(x: -10, y: 0, width: UIImage(named: "ojitocerrado")!.size.width, height: UIImage(named: "ojitocerrado")!.size.height)
//        loginContra.rightView = contentView
//        loginContra.rightViewMode = .always
//
//        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped(tapGestureRecognizer:)))
//        loginContra.isUserInteractionEnabled = true
//        loginContra.addGestureRecognizer(tapGestureRecognizer)
    }
    
//    @objc func imageTapped(tapGestureRecognizer: UITapGestureRecognizer){
//        let tappedImage = tapGestureRecognizer.view as! UIImageView
//        if iconClick{
//            iconClick = false
//            tappedImage.image = UIImage(named: "ojitoabierto")
//            loginContra.isSecureTextEntry = false
//        }else {
//            iconClick = true
//            tappedImage.image = UIImage(named: "ojitocerrado")
//            loginContra.isSecureTextEntry = true
//        }
//
//    }
    //FIN OJITOS CERRADOS Y ABIERTOS CONTRASENA
    
    

    //INICIO VALIDACION CAMPOS
    
    
    func resetCampos(){
        btnLogin.isEnabled = false

        labelCorreoInvalido.isHidden = false
        labelContraInvalida.isHidden = false

        labelCorreoInvalido.text = " "
        labelContraInvalida.text = " "

        loginCorreo.text = ""
        loginContra.text = ""
    }

    @IBAction func actionBtnLogin(_ sender: Any) {
        let login = Login(username: loginCorreo.text!, password: loginContra.text!)
                
        ApiServiceImplementation().enviarDatosLogin(login: login) { result in
            switch result {
            case .success(let response):
                self.data_login = response
                self.token = self.data_login?.token
                print(self.data_login!)
                print(self.token)
                if self.token != ""  {
                    UserDefaultManager.setToken(self.token)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                        self.resetCampos()
                        //      self.checkFormaValida()
                        let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerAreaPersonal") as! ViewControllerAreaPersonal
                        self.navigationController?.pushViewController(storyboard, animated: true)
                        ViewControllerPerfil.itembar?[ViewControllerPerfil.itemPlantilla].isEnabled = true
                        ViewControllerPerfil.itembar?[ViewControllerPerfil.itemLigas].isEnabled = true
                    }
                    
                
                
                }
            case .failure(let error):
                print("Error fetching data: \(error.localizedDescription)")
                self.contrasenaIncorrecta("Datos incorrectos")
                
                //self.contrasenaIncorrecta("Error de conexión")
                self.btnLogin.isEnabled = true
            }
        }
        setupAnimationView()
        
//fin cargar token
    }

    @IBAction func actionCorreo(_ sender: Any) {
        if let email = loginCorreo.text{
            if let mensajeError = emailInvalido(email){
                labelCorreoInvalido.text = mensajeError
                labelCorreoInvalido.isHidden = false
            }
            else{
                labelCorreoInvalido.isHidden = true
            }
        }
       checkFormaValida()
    }
    

    func emailInvalido(_ value: String) -> String?{
//        let mailRegex = "(.)@([A-z])[.]([A-z]{1,4}|([A-z]{1,4}).([A-z]{1,4}))"
        let mailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{3,64}"
        let predicate = NSPredicate(format: "SELF MATCHES %@", mailRegex)
        if !predicate.evaluate(with: value){
            return "Correo Inválido"
        }
        return nil
    }

    func checkFormaValida(){
        if labelCorreoInvalido.isHidden && labelContraInvalida.isHidden{
            btnLogin.isEnabled = true
        }
        else{
            btnLogin.isEnabled = false
        }
    }

    @IBAction func actionContra(_ sender: Any) {
        if let contra = loginContra.text{
            if let mensajeError = contraInvalida(contra){
                labelContraInvalida.text = mensajeError
                labelContraInvalida.isHidden = false
            }
            else{
                labelContraInvalida.isHidden = true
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
    //FIN VALIDACION CAMPOS
    
    @IBAction func btnActionOlvidasteContra(_ sender: Any) {
        let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerRecuperarContra") as! ViewControllerRecuperarContra
        self.navigationController?.pushViewController(storyboard, animated: true)
    }
    
    @IBAction func toggleContra(_ sender: UIButton) {
        if loginContra.isSecureTextEntry {
            loginContra.isSecureTextEntry = false
            sender.setTitle("Ocultar", for: .normal)
        } else {
            loginContra.isSecureTextEntry = true
            sender.setTitle("Mostrar", for: .normal)
        }
    }
    
}

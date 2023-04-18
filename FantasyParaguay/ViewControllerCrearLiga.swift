//
//  ViewControllerCrearLiga.swift
//  FantasyParaguay
//
//  Created by Carlos Rey on 2023-04-10.
//

import UIKit

class ViewControllerCrearLiga: UIViewController {
    var data_crearLiga : LigaPost? = nil
    @IBOutlet weak var checkbton: UIButton!
    @IBOutlet weak var check: UIImageView!
    @IBOutlet weak var crearligabtn: UIButton!
    @IBOutlet weak var liganombre: UITextField!
    var ligaprivada = false
    var nombredelaliga: String = ""
    var ban = 2
    override func viewDidLoad() {
        super.viewDidLoad()
        crearligabtn.layer.cornerRadius = 10
        checkbton.clipsToBounds = true
        check.isHidden = true
        crearligabtn.layer.borderWidth = 2
        crearligabtn.layer.borderColor = UIColor.systemGreen.cgColor
        
    }
    
    @IBAction func checkbox(_ sender: UIButton) {
        if ban%2 == 0 {
            ligaprivada = true
            check.isHidden = false
        } else {
            ligaprivada = false
            check.isHidden = true
        }
        ban+=1
        print(ligaprivada)
    }
    
    @IBAction func crearliga(_ sender: UIButton) {
        nombredelaliga = liganombre.text!
        if nombredelaliga == "" {
            do {
                let alertController = UIAlertController(title: "ERROR!", message: "No se verifica nombre de la Liga", preferredStyle: .alert)
                        
                        // Agregar acciones al alert
                        let okAction = UIAlertAction(title: "OK", style: .default) { (_) in
                            // Lógica cuando el usuario toca el botón OK
                        }
                        alertController.addAction(okAction)
                        
                        let cancelAction = UIAlertAction(title: "Cancelar", style: .cancel) { (_) in
                            // Lógica cuando el usuario toca el botón Cancelar
                        }
                        alertController.addAction(cancelAction)
                        
                        // Personalizar el alert
                        alertController.view.tintColor = UIColor.black // Cambia el color del botón de acciones
                        
                        self.present(alertController, animated: true, completion: nil)
            }
        }
        
        let liga = Liga(nombre: nombredelaliga, privado: ligaprivada)
        
        
        
        UserDefaultManager.setToken("e373673b9af1c38358643c6041e0f5c20641901a")


        ApiServiceImplementation().enviarLiga(liga: liga, token: UserDefaultManager.getToken()){ result in
            switch result {
            case .success(let response):
                self.data_crearLiga = response
                
            case .failure(let error):
                print("Error fetching data: \(error.localizedDescription)")
            }
        }
        let alertController = UIAlertController(title: "CREADO", message: "se ha creado la liga ", preferredStyle: .alert)
                
                // Agregar acciones al alert
                let okAction = UIAlertAction(title: "OK", style: .default) { (_) in
                    // Lógica cuando el usuario toca el botón OK
                }
                alertController.addAction(okAction)
                // Personalizar el alert
                alertController.view.tintColor = UIColor.black // Cambia el color del botón de acciones
                
                self.present(alertController, animated: true, completion: nil)
        liganombre.text = ""
        check.isHidden = true
    }
}

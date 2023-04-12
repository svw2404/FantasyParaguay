//
//  ViewControllerResultados.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import UIKit

class ViewControllerResultados: UIViewController {
    var data_jugadores = [Jugadores]()
    var data_registro: RegistroResponse? = nil
    var data_login: LoginResponse? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        ApiServiceImplementation().getJugadores(){ Result in
            self.data_jugadores = Result
            // Do any additional setup after loading the view.
        }
        
        
        let login = Login(username: "a@gmail.com", password: "12345678")
         
         ApiServiceImplementation().enviarDatosLogin(login: login) { result in
             switch result {
             case .success(let response):
                 self.data_login = response
             case .failure(let error):
                 print("Error fetching data: \(error.localizedDescription)")
         }
    }
        
        
        
        
        
        
        
    }
}


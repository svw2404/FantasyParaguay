//
//  ViewControllerResultados.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import UIKit

class ViewControllerResultados: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var array = ["holasad", "asdasdd", "fffaff", "Sportivo Trinidense", "fffaff", "ffaafaff"]
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return array.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celda = tableVieww.dequeueReusableCell(withIdentifier: "TableViewCell", for: indexPath) as! TableViewCellResultados
        
        celda.team1.text = array[indexPath.row]
//        celda.team2.text = array[indexPath.row]
        
        return celda
    }
    

    @IBOutlet weak var tableVieww: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableVieww.register(UINib(nibName: "TableViewCellResultados", bundle: nil), forCellReuseIdentifier: "TableViewCell")
//DELEGATES
        tableVieww.delegate = self
        tableVieww.dataSource = self
        
        
                
                
                
                
                
//        let registro = Registro(email: "b@gmail.com", password: "12345678", genero: "hombre", fecha_nacimiento: "2023-03-22", nro_telefono: "0992314464", full_name: "Alana Benitez")
//                
//        ApiServiceImplementation().enviarRegistro(registro: registro) { result in
//            switch result {
//            case .success(let response):
//                self.data_registro = response
//            case .failure(let error):
//                print("Error fetching data: \(error.localizedDescription)")
//            }
//        }
        
        
        
        
        
    }

}
        
                



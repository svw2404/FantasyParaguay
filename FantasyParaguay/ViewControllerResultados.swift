//
//  ViewControllerResultados.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import UIKit

class ViewControllerResultados: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var arrayResultados = [Partidos]()
    
    

    
    @IBOutlet weak var tableVieww: UITableView!
    
    
    
    static var itemPlantilla = 1
    static var itemLigas = 2
    static var itembar: [UITabBarItem]? = nil
    
    override func viewDidLoad() {
        super.viewDidLoad()
        ViewControllerResultados.itembar = tabBarController?.tabBar.items
        if UserDefaultManager.getToken() == ""{
              // Deshabilitar el Navigation Item
            ViewControllerResultados.itembar?[ViewControllerResultados.itemPlantilla].isEnabled = false
            ViewControllerResultados.itembar?[ViewControllerResultados.itemLigas].isEnabled = false
        }
        else{
            ViewControllerResultados.itembar?[ViewControllerResultados.itemPlantilla].isEnabled = true
            ViewControllerResultados.itembar?[ViewControllerResultados.itemLigas].isEnabled = true
            
        }
        tableVieww.register(UINib(nibName: "TableViewCellResultados", bundle: nil), forCellReuseIdentifier: "TableViewCell")
        //DELEGATES
        tableVieww.delegate = self
        tableVieww.dataSource = self
        
        ApiServiceImplementation().getPartidos{ result in
            self.arrayResultados = result
            self.tableVieww.reloadData()
        }
        
        
        
        
        
    }
}
    
extension ViewControllerResultados {
    
            func dia(_ data: String) -> String{
                var nueva = ""
                data.forEach{ char in
                    nueva += String(char)
                }
                nueva = nueva.replacingOccurrences(of: "-", with: "/")
                nueva = String(nueva.reversed())
                
                let mutableString = NSMutableString(string: nueva)
                
                mutableString.replaceCharacters(in: NSRange(location: 1, length: 1), with: String(nueva[nueva.index(nueva.startIndex, offsetBy: 0)]))
                mutableString.replaceCharacters(in: NSRange(location: 0, length: 1), with: String(nueva[nueva.index(nueva.startIndex, offsetBy: 1)]))
                mutableString.replaceCharacters(in: NSRange(location: 3, length: 1), with: String(nueva[nueva.index(nueva.startIndex, offsetBy: 4)]))
                mutableString.replaceCharacters(in: NSRange(location: 4, length: 1), with: String(nueva[nueva.index(nueva.startIndex, offsetBy: 3)]))
                nueva = String(mutableString)
                
                
                //                nueva = replace(nueva, 1,
                //                                nueva[nueva.index(nueva.startIndex, offsetBy: 0)])
                //
                //                nueva = replace(nueva, 0,
                //                nueva2[nueva2.index(nueva2.startIndex, offsetBy: 1)])
                
                let array = Array(nueva)
                nueva = ""
                for i in 0...4 {
                    nueva += String(array[i])
                }
                return nueva
            }
            func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
                return arrayResultados.count
            }
            
            func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
                let celda = tableVieww.dequeueReusableCell(withIdentifier: "TableViewCell", for: indexPath) as! TableViewCellResultados
                
                celda.team1.text = arrayResultados[indexPath.row].equipo_local
                celda.team2.text = arrayResultados[indexPath.row].equipo_visitante
                celda.team2Score.text = String(arrayResultados[indexPath.row].goles_visitane)
                celda.scoreTeam1.text = String(arrayResultados[indexPath.row].goles_local)
                celda.labelFechaPartido.text = dia(arrayResultados[indexPath.row].fecha)
                
                
                
                if let url = URL(string: arrayResultados[indexPath.row].equipo_local_imagen) {
                    DispatchQueue.global().async {
                        if let data = try? Data(contentsOf: url),
                           let image = UIImage(data: data) {
                            DispatchQueue.main.async {
                                celda.team1Icon.image = image
                            }
                        }
                    }
                }
                
                if let url = URL(string: arrayResultados[indexPath.row].equipo_visitante_imagen) {
                    DispatchQueue.global().async {
                        if let data = try? Data(contentsOf: url),
                           let image = UIImage(data: data) {
                            DispatchQueue.main.async {
                                celda.team2Icon.image = image
                            }
                        }
                    }
                }
                
                celda.buttonMasInfo.addTarget(self, action: #selector(verMasAction(sender:)), for: .touchUpInside)
                return celda
            }
    
            @objc func verMasAction(sender: UIButton){
               // navegar
                DispatchQueue.main.async {
                    self.performSegue(withIdentifier: "viewControllerInfoPartido", sender: self)
                }
            }
        
    
    
}

    
                
                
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
        
        
        
        
        


        
                



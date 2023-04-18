//
//  ViewControllerUnirseLiga.swift
//  FantasyParaguay
//
//  Created by Carlos Rey on 2023-04-07.
//

import UIKit

class ViewControllerUnirseLiga: UIViewController {

    @IBOutlet weak var buscar: UISearchBar!
    
    var data_unirse : UnirsePost? = nil
    @IBOutlet weak var Ligasdisponibles: UITableView!
    var texto : String = " "
    var data = [InfoLigas]()
    var data2 = [InfoLigas]()
    var ban: Int = 0
//    var puntos = [3000.0, 2200, 1500,400]
    var puntosordenados: [Double] = []
    override func viewDidLoad() {
        super.viewDidLoad()
//        puntosordenados = puntos
//        puntosordenados.sort(by: >)
        Ligasdisponibles.register(UINib(nibName: "TableViewCell", bundle: nil), forCellReuseIdentifier: "itemLigas")
        ApiServiceImplementation().getLigas(){ Result in
            self.data = Result
            self.data2 = Result
            DispatchQueue.main.async {
                self.Ligasdisponibles.reloadData()
            }
        }
        
        buscar.delegate = self
        Ligasdisponibles.delegate = self
        Ligasdisponibles.dataSource = self
        data2 = data
    }
    
}
extension ViewControllerUnirseLiga: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        if let textFieldInsideSearchBar = searchBar.value(forKey: "searchField") as? UITextField {
                    textFieldInsideSearchBar.textColor = UIColor.black // Cambia el color del texto a rojo
                }
        data2 = []
        if searchText == "" {
             data2 = data
            self.Ligasdisponibles.reloadData()
        } else {
            for indice in  data {
                if indice.nombre.lowercased().contains(searchText.lowercased()){
                    data2.append(indice)
                }
            }
        }
        self.Ligasdisponibles.reloadData()
    }
}

extension ViewControllerUnirseLiga: UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data2.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = Ligasdisponibles.dequeueReusableCell(withIdentifier: "itemLigas", for: indexPath) as!
        TableViewCell
        cell.nombre.text = data2[indexPath.row].nombre
        if data2[indexPath.row].privado == false {
            cell.tipo.text = "Publico"
        } else {
            cell.tipo.text = "Privado"
        }
        cell.unirse.tag = data2[indexPath.row].id
        cell.unirse.addTarget(self, action: #selector(unirseAction(sender:)), for: .touchUpInside)
//        if puntosordenados[indexPath.row] >= 1000{
//            puntosordenados[indexPath.row] = (puntosordenados[indexPath.row] / 1000)
//            cell.puntos.text = String(Int(puntosordenados[indexPath.row])) + "k"
//        } else {
//            cell.puntos.text = String(Int(puntosordenados[indexPath.row]))
//        }
        return cell
    }
    
    @objc func unirseAction(sender: UIButton){
        // hacer el post sacando el id del label
        UserDefaultManager.setToken("e373673b9af1c38358643c6041e0f5c20641901a")
        sender.tag // id
        
        let liga = Unirse(liga: sender.tag)
        
        ApiServiceImplementation().unirseLiga(liga: liga, token: UserDefaultManager.getToken()){ result in
            switch result {
            case .success(let response):
                self.data_unirse = response
                print(self.data_unirse)
            case .failure(let error):
                print("Error fetching data: \(error.localizedDescription)")
            }
        }
            let alertController = UIAlertController(title: "EXITO!", message: "te uniste a la liga", preferredStyle: .alert)
            // Agregar acciones al alert
            let okAction = UIAlertAction(title: "OK", style: .default) { (_) in
                // Lógica cuando el usuario toca el botón OK
            }
            alertController.addAction(okAction)
            // Personalizar el alert
            alertController.view.tintColor = UIColor.black // Cambia el color del botón de acciones
            self.present(alertController, animated: true, completion: nil)
    }
    

}

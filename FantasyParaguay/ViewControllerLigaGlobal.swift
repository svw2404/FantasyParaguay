//
//  ViewControllerLigaGlobal.swift
//  FantasyParaguay
//
//  Created by Carlos Rey on 2023-04-04.
//

import UIKit

class ViewControllerLigaGlobal: UIViewController {

    @IBOutlet weak var Ligaglobaltableview: UITableView!
    var data = [InfoLigas]()
    var num: Int = 0
    var puntos = [3000.0, 2200.0, 1500.0,400.0]
    var puntosordenados: [Double] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        puntosordenados = puntos
        puntosordenados.sort(by: >)
        Ligaglobaltableview.register(UINib(nibName: "TableViewCellGlobal", bundle: nil), forCellReuseIdentifier: "item1")
        ApiServiceImplementation().getLigas { Result in
            self.data = Result
            DispatchQueue.main.async {
                self.Ligaglobaltableview.reloadData()
            }
        }
        Ligaglobaltableview.delegate = self
        Ligaglobaltableview.dataSource = self
    }
}


extension ViewControllerLigaGlobal: UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        num = indexPath.row
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = Ligaglobaltableview.dequeueReusableCell(withIdentifier: "item1", for: indexPath) as!
        TableViewCellGlobal
        cell.Liganame.text = data[indexPath.row].nombre
        if data[indexPath.row].privado {
            cell.Playername.text = "Privado"
        } else {
            cell.Playername.text = "Publico"
        }
        
        cell.Posicion.text = String(indexPath.row+1)
        // conversion de numeros
//        if puntosordenados[indexPath.row] >= 1000{
//            puntosordenados[indexPath.row] = (puntosordenados[indexPath.row] / 1000)
//            cell.TotalPuntos.text = String(Int(puntosordenados[indexPath.row])) + "k"
//        } else {
//            cell.TotalPuntos.text = String(Int(puntosordenados[indexPath.row]))
//
//        }
        return cell
    }
}

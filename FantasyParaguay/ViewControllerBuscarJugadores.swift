//
//  ViewControllerBuscarJugadores.swift
//  FantasyParaguay
//
//  Created by Santiago Nuñez on 2023-04-11.
//

import UIKit
import DropDown

class ViewControllerBuscarJugadores: UIViewController {

    @IBOutlet weak var vwDropDownPosicion: UIView!
    @IBOutlet weak var lblPosicion: UILabel!
    @IBOutlet weak var btnPosicion: UIButton!
    @IBOutlet weak var vwDropDownPrecio: UIView!
    @IBOutlet weak var lblPrecio: UILabel!
    @IBOutlet weak var vwDropDownClubes: UIView!
    @IBOutlet weak var lblClubes: UILabel!
    @IBOutlet weak var jugadoresTableView: UITableView!
    
    
        // Do any additional setup after loading the view.
    
    
    let dropDownPosicion = DropDown()
    let posicionArray = ["Cualquiera","POR","DEF","MED","DEL"]
    
    let dropDownPrecio = DropDown()
    let precioArray = ["Cualquiera","1000000","5000000","10000000","15000000","20000000"]
    
    var data = [Jugadores]()
    
    let dropDownClubes = DropDown()
    let clubesArray = ["Cualquiera","Cerro Porteño","Olimpia","Guarani","Nacional","Libertad","Luqueño","Trinidense","Gral. Caballero","Ameliano","Resistencia","Tacuary","Guaireña"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        jugadoresTableView.register(UINib(nibName: "TableViewCellBuscarJugadores", bundle: nil), forCellReuseIdentifier: "celdaJugador")
        ApiServiceImplementation().getJugadores(posicion: "", precio: ""){ Result in
            self.data = Result
            DispatchQueue.main.async {
                self.jugadoresTableView.reloadData()
            }
            self.jugadoresTableView.delegate = self
            self.jugadoresTableView.dataSource = self
        }
        filtros()
        }
    
    
    @IBAction func showPosicionesOptions (_ sender:Any){
        dropDownPosicion.show()
    }
    @IBAction func showPrecioOptions (_ sender:Any){
        dropDownPrecio.show()
    }
    @IBAction func showClubesOptions (_ sender:Any){
        dropDownClubes.show()
    }
    
    func filtros(){
        var item_posicion = ""
        var item_precio = ""
        dropDownPosicion.anchorView = vwDropDownPosicion
        dropDownPosicion.dataSource = posicionArray
        dropDownPosicion.bottomOffset = CGPoint(x:0,y:(dropDownPosicion.anchorView?.plainView.bounds.height)!)
        dropDownPosicion.topOffset = CGPoint(x:0,y:-(dropDownPosicion.anchorView?.plainView.bounds.height)!)
        dropDownPosicion.direction = .bottom
        dropDownPosicion.selectionAction = {[unowned self] (index:Int, item:String)in
            print("Selected Item: \(item) at index: \(index)")
            self.lblPosicion.text = posicionArray[index]
            
            if posicionArray.firstIndex(of: item)  == 0{
                item_posicion = ""
            }
            else{item_posicion = item}
            ApiServiceImplementation().getJugadores(posicion: "&posicion=" + item_posicion, precio: "&precio=" + item_precio){ Result in
                    self.data = Result
                    DispatchQueue.main.async {
                        self.jugadoresTableView.reloadData()
                    }
                    self.jugadoresTableView.delegate = self
                    self.jugadoresTableView.dataSource = self
                }
            }
        
        dropDownPrecio.anchorView = vwDropDownPrecio
        dropDownPrecio.dataSource = precioArray
        dropDownPrecio.bottomOffset = CGPoint(x:0,y:(dropDownPrecio.anchorView?.plainView.bounds.height)!)
        dropDownPosicion.topOffset = CGPoint(x:0,y:-(dropDownPrecio.anchorView?.plainView.bounds.height)!)
        dropDownPrecio.direction = .bottom
        dropDownPrecio.selectionAction = {[unowned self] (index:Int, item:String)in
            print("Selected Item: \(item) at index: \(index)")
            self.lblPrecio.text = precioArray[index]
            
            if precioArray.firstIndex(of: item)  == 0 {
                item_precio = ""
            }
            else{item_precio = item}
            ApiServiceImplementation().getJugadores(posicion: "&posicion=" + item_posicion, precio: "&precio=" + item_precio){ Result in
                    self.data = Result
                    DispatchQueue.main.async {
                        self.jugadoresTableView.reloadData()
                    }
                    self.jugadoresTableView.delegate = self
                    self.jugadoresTableView.dataSource = self
                }
            
            }
        
        dropDownClubes.anchorView = vwDropDownClubes
        dropDownClubes.dataSource = clubesArray
        dropDownClubes.bottomOffset = CGPoint(x:0,y:(dropDownClubes.anchorView?.plainView.bounds.height)!)
        dropDownClubes.topOffset = CGPoint(x:0,y:-(dropDownClubes.anchorView?.plainView.bounds.height)!)
        dropDownClubes.direction = .bottom
        dropDownClubes.selectionAction = {[unowned self] (index:Int, item:String)in
            print("Selected Item: \(item) at index: \(index)")
            self.lblClubes.text = clubesArray[index]
            }
        }
}

extension ViewControllerBuscarJugadores: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = jugadoresTableView.dequeueReusableCell(withIdentifier: "celdaJugador", for: indexPath) as! TableViewCellBuscarJugadores
        cell.lblNombreJugador.text = data[indexPath.row].nombre_abreviado
        cell.lblEquipo.text = data[indexPath.row].equipo
        cell.lblPosicion.text = data[indexPath.row].posicion
        cell.lblPrecio.text = String(data[indexPath.row].precio)
        cell.lblPuntos.text = "0"
        return cell
    }
    
}


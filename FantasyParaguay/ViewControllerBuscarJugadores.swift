//
//  ViewControllerBuscarJugadores.swift
//  FantasyParaguay
//
//  Created by Santiago Nuñez on 2023-04-11.
//

import UIKit
import DropDown

class ViewControllerBuscarJugadores: UIViewController {
    var counter: Int? = nil
    static var objeto_jugador: Jugadores? = nil
    static var index: Int? = nil
    @IBOutlet weak var vwDropDownPosicion: UIView!
    @IBOutlet weak var lblPosicion: UILabel!
    @IBOutlet weak var btnPosicion: UIButton!
    @IBOutlet weak var vwDropDownPrecio: UIView!
    @IBOutlet weak var lblPrecio: UILabel!
    @IBOutlet weak var vwDropDownClubes: UIView!
    @IBOutlet weak var lblClubes: UILabel!
    @IBOutlet weak var jugadoresTableView: UITableView!
    @IBOutlet weak var btnPrecio: UIButton!
    @IBOutlet weak var btnClubes: UIButton!
    
    var filter: String? = nil
        // Do any additional setup after loading the view.
    
    
    let dropDownPosicion = DropDown()
        let posicionArray = ["Cualquiera","POR","DEF","MED","DEL"]
        
        let dropDownPrecio = DropDown()
        let precioArray = ["Cualquiera","1000000","5000000","10000000","15000000","20000000"]
        
        var data = [Jugadores]()
        
        let dropDownClubes = DropDown()
        let clubesArray = ["Cualquiera","Cerro Porteño","Olimpia","Guarani","Nacional","Libertad","Luqueño","Trinidense","General Caballero","Ameliano","Resistencia","Tacuary","Guaireña"]
        
        override func viewDidLoad() {
            super.viewDidLoad()
            counter = 0
            lblPosicion.layer.cornerRadius = 10
            btnPosicion.layer.borderWidth = 2
            btnPosicion.layer.cornerRadius = 5
            btnPosicion.layer.borderColor = UIColor.systemGreen.cgColor
            
            lblPrecio.layer.cornerRadius = 10
            btnPrecio.layer.borderWidth = 2
            btnPrecio.layer.cornerRadius = 5
            btnPrecio.layer.borderColor = UIColor.systemGreen.cgColor
            
            lblClubes.layer.cornerRadius = 10
            btnClubes.layer.borderWidth = 2
            btnClubes.layer.cornerRadius = 5
            btnClubes.layer.borderColor = UIColor.systemGreen.cgColor
            jugadoresTableView.register(UINib(nibName: "TableViewCellBuscarJugadores", bundle: nil), forCellReuseIdentifier: "celdaJugador")
            
            if counter == 0 {
                filter = "&posicion=" + ViewControllerPickTeam.busqueda!
                
                lblPosicion.text = ViewControllerPickTeam.busqueda!
            }
            else{
                filter = ""
            }
            ApiServiceImplementation().getJugadores(posicion: "" + filter!, precio: "",equipo__nombre: ""){ Result in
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
            counter=1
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
            var item_equipo = ""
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
                
                ApiServiceImplementation().getJugadores(posicion: "&posicion=" + item_posicion, precio: "&precio=" + item_precio, equipo__nombre: "&equipo__nombre=" + item_equipo){ Result in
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
                ApiServiceImplementation().getJugadores(posicion: "&posicion=" + item_posicion, precio: "&precio=" + item_precio , equipo__nombre: "&equipo__nombre=" + item_equipo){ Result in
                        self.data = Result
                        DispatchQueue.main.async {
                            self.jugadoresTableView.reloadData()
                        }
                        self.jugadoresTableView.delegate = self
                        self.jugadoresTableView.dataSource = self
                    }
                
                }
            let escapedString = item_equipo.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed)
            print(escapedString!)
            dropDownClubes.anchorView = vwDropDownClubes
            dropDownClubes.dataSource = clubesArray
            dropDownClubes.bottomOffset = CGPoint(x:0,y:(dropDownClubes.anchorView?.plainView.bounds.height)!)
            dropDownClubes.topOffset = CGPoint(x:0,y:-(dropDownClubes.anchorView?.plainView.bounds.height)!)
            dropDownClubes.direction = .bottom
            dropDownClubes.selectionAction = {[unowned self] (index:Int, item:String)in
                print("Selected Item: \(item) at index: \(index)")
                self.lblClubes.text = clubesArray[index]
                let escapedString = item.addingPercentEncoding(withAllowedCharacters: .urlHostAllowed)
                print(escapedString!)
                if precioArray.firstIndex(of: item)  == 0 {
                    item_equipo = ""
                }
                else{item_equipo = escapedString!}
                ApiServiceImplementation().getJugadores(posicion: "&posicion=" + item_posicion, precio: "&precio=" + item_precio , equipo__nombre: "&equipo__nombre=" + item_equipo){ Result in
                        self.data = Result
                        DispatchQueue.main.async {
                            self.jugadoresTableView.reloadData()
                        }
                        self.jugadoresTableView.delegate = self
                        self.jugadoresTableView.dataSource = self
                    }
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
//            cell.lblEquipo.text = data[indexPath.row].equipo
            cell.lblPosicion.text = data[indexPath.row].posicion
            cell.lblPrecio.text = "0"
            cell.lblPuntos.text = "0"
            cell.imageLogo.image = UIImage(named: hashmapLogo[data[indexPath.row].equipo!]!)
            
            return cell
        }
        
        func tableView(_ tableview: UITableView, didSelectRowAt indexPath: IndexPath){
            let cell = jugadoresTableView.dequeueReusableCell(withIdentifier: "celdaJugador", for: indexPath) as! TableViewCellBuscarJugadores
            
            
            
            ViewControllerPickTeam.seleccion = true
            
            ViewControllerBuscarJugadores.index =  ViewControllerPickTeam.index
            
            
            
            ViewControllerBuscarJugadores.objeto_jugador = Jugadores(equipo:data[indexPath.row].equipo,
                                           id: data[indexPath.row].id,
                                           id_api: data[indexPath.row].id_api,
                                           nombre_abreviado: data[indexPath.row].nombre_abreviado,
                                           nombre: data[indexPath.row].nombre,
                                           apellido: data[indexPath.row].apellido,
                                           posicion: data[indexPath.row].posicion,
                                           peso: data[indexPath.row].peso,
                                           altura: data[indexPath.row].altura,
                                           foto: data[indexPath.row].foto,
                                           foto_image: data[indexPath.row].foto_image,
                                           nacionalidad: data[indexPath.row].nacionalidad,
                                           fecha_nacimiento: data[indexPath.row].fecha_nacimiento,
                                           precio: data[indexPath.row].precio,
                                           lesionado: data[indexPath.row].lesionado
            )
            
            ViewControllerPickTeam.listaOriginal[ViewControllerPickTeam.index!] = ViewControllerBuscarJugadores.objeto_jugador!
            
            /*
            "id": 1,
                "equipo": "Olimpia",
                "id_api": 111,
                "nombre_abreviado": "G. Olveira",
                "nombre": "Gastón Hernán",
                "apellido": "Olveira Echeverría",
                "posicion": "POR",
                "peso": "81.00",
                "altura": "1.81",
                "foto": null,
                "foto_image": "http://192.168.16.90:3000/1.-GASTON-OLVEIRA.png",
                "nacionalidad": "Uruguay",
                "fecha_nacimiento": "1993-04-21",
                "precio": 1000,
                "lesionado": null
            */
            
            
            performSegue(withIdentifier: "irPlantilla", sender: self)
            //navigationController?.popViewController(animated: true)
        }
    }


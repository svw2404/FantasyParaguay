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
    
    let dropDownPosicion = DropDown()
    let posicionArray = ["Todos","POR","DEF","MED","DEL"]
    
    let dropDownPrecio = DropDown()
    let precioArray = ["1.000.000","5.000.000","10.000.000","15.000.000","20.000.000"]
    
    let dropDownClubes = DropDown()
    let clubesArray = ["Cerro Porteño","Olimpia","Guarani","Nacional","Libertad","Luqueño","Trinidense","Gral. Caballero","Ameliano","Resistencia","Tacuary","Guaraña"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        btnPosicion.isHidden = true
//        lblPosicion.text = "Seleccione la Posicion"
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
        dropDownPosicion.anchorView = vwDropDownPosicion
        dropDownPosicion.dataSource = posicionArray
        dropDownPosicion.bottomOffset = CGPoint(x:0,y:(dropDownPosicion.anchorView?.plainView.bounds.height)!)
        dropDownPosicion.topOffset = CGPoint(x:0,y:-(dropDownPosicion.anchorView?.plainView.bounds.height)!)
        dropDownPosicion.direction = .bottom
        dropDownPosicion.selectionAction = {[unowned self] (index:Int, item:String)in
            print("Selected Item: \(item) at index: \(index)")
            self.lblPosicion.text = posicionArray[index]
            }
        
        dropDownPrecio.anchorView = vwDropDownPrecio
        dropDownPrecio.dataSource = precioArray
        dropDownPrecio.bottomOffset = CGPoint(x:0,y:(dropDownPrecio.anchorView?.plainView.bounds.height)!)
        dropDownPosicion.topOffset = CGPoint(x:0,y:-(dropDownPrecio.anchorView?.plainView.bounds.height)!)
        dropDownPrecio.direction = .bottom
        dropDownPrecio.selectionAction = {[unowned self] (index:Int, item:String)in
            print("Selected Item: \(item) at index: \(index)")
            self.lblPrecio.text = precioArray[index]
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


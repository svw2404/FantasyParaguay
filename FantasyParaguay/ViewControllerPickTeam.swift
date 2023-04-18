//
//  ViewControllerPickTeam.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-04-12.
//

import Foundation
import UIKit

class ViewControllerPickTeam: UIViewController, UIGestureRecognizerDelegate {
    
    var jugador1 = Jugadores(equipo: "Olimpia", id: 1, id_api: 1, nombre_abreviado: "Olv", nombre: "Gaston", apellido: "Olveira", posicion: "POR", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador2 = Jugadores(equipo: "Cerro", id: 1, id_api: 1, nombre_abreviado: "S.Pulpito", nombre: "Sergio", apellido: "Pulpito", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador3 = Jugadores(equipo: "Cerro", id: 1, id_api: 1, nombre_abreviado: "L.Abelardo", nombre: "Luis", apellido: "Abelardo", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador4 = Jugadores(equipo: "Libertad", id: 1, id_api: 1, nombre_abreviado: "I.Don", nombre: "Ignacio", apellido: "Don", posicion: "POR", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador5 = Jugadores(equipo: "Nacional", id: 1, id_api: 1, nombre_abreviado: "R.Rodriguez", nombre: "Rodolfo", apellido: "Rodriguez", posicion: "POR", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador6 = Jugadores(equipo: "Nacional", id: 1, id_api: 1, nombre_abreviado: "J.Santacruz", nombre: "Juan", apellido: "Santacruz", posicion: "DEL", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador7 = Jugadores(equipo: "Olimpia", id: 1, id_api: 1, nombre_abreviado: "L.Caceres", nombre: "Luis", apellido: "Caceres", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador8 = Jugadores(equipo: "Guarani", id: 1, id_api: 1, nombre_abreviado: "A.Benitez", nombre: "ALcides", apellido: "Benitez", posicion: "DEL", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador9 = Jugadores(equipo: "Guarani", id: 1, id_api: 1, nombre_abreviado: "R.ROdriguez", nombre: "Rene", apellido: "Rodriguez", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador10 = Jugadores(equipo: "Olimpia", id: 1, id_api: 1, nombre_abreviado: "A.Balbuena", nombre: "Andres", apellido: "Balbuena", posicion: "MED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador11 = Jugadores(equipo: "Guarani", id: 1, id_api: 1, nombre_abreviado: "W.Ortiz", nombre: "Walter", apellido: "Ortiz", posicion: "MED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador12 = Jugadores(equipo: "Nacional", id: 1, id_api: 1, nombre_abreviado: "R.Garcia", nombre: "Rolando", apellido: "Garcia", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador13 = Jugadores(equipo: "Luque", id: 1, id_api: 1, nombre_abreviado: "D.Gonzalez", nombre: "Digno", apellido: "Gonzalez", posicion: "DEL", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador14 = Jugadores(equipo: "Luque", id: 1, id_api: 1, nombre_abreviado: "M.Medina", nombre: "Marcelo", apellido: "Medina", posicion: "MED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
        var jugador15 = Jugadores(equipo: "Guarani", id: 1, id_api: 1, nombre_abreviado: "J.Caceres", nombre: "Juan", apellido: "Caceres", posicion: "MMED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
    
    
        static var listaOriginal = [Jugadores(equipo: "Olimpia", id: 1, id_api: 1, nombre_abreviado: "S.Olveira", nombre: "Gaston", apellido: "Olveira", posicion: "POR", peso: "80", altura: "1.81", foto: nil, foto_image: nil, nacionalidad: "uruguayo", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Cerro Porteño", id: 1, id_api: 1, nombre_abreviado: "S.Pulpito", nombre: "Sergio", apellido: "Pulpito", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Cerro Porteño", id: 1, id_api: 1, nombre_abreviado: "L.Abelardo", nombre: "Luis", apellido: "Abelardo", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Libertad", id: 1, id_api: 1, nombre_abreviado: "I.Don", nombre: "Ignacio", apellido: "Don", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Nacional", id: 1, id_api: 1, nombre_abreviado: "R.Rodriguez", nombre: "Rodolfo", apellido: "Rodriguez", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Nacional", id: 1, id_api: 1, nombre_abreviado: "J.Santacruz", nombre: "Juan", apellido: "Santacruz", posicion: "MED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Olimpia", id: 1, id_api: 1, nombre_abreviado: "L.Caceres", nombre: "Luis", apellido: "Caceres", posicion: "MED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Guarani", id: 1, id_api: 1, nombre_abreviado: "A.Benitez", nombre: "ALcides", apellido: "Benitez", posicion: "MED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Guarani", id: 1, id_api: 1, nombre_abreviado: "R.Rodriguez", nombre: "Rene", apellido: "Rodriguez", posicion: "DEL", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Olimpia", id: 1, id_api: 1, nombre_abreviado: "A.Balbuena", nombre: "Andres", apellido: "Balbuena", posicion: "DEL", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Guarani", id: 1, id_api: 1, nombre_abreviado: "W.Ortiz", nombre: "Walter", apellido: "Ortiz", posicion: "DEL", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Nacional", id: 1, id_api: 1, nombre_abreviado: "R.Garcia", nombre: "Rolando", apellido: "Garcia", posicion: "POR", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Luqueño", id: 1, id_api: 1, nombre_abreviado: "D.Gonzalez", nombre: "Digno", apellido: "Gonzalez", posicion: "DEF", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Luqueño", id: 1, id_api: 1, nombre_abreviado: "M.Medina", nombre: "Marcelo", apellido: "Medina", posicion: "MED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false),
                                   Jugadores(equipo: "Guarani", id: 1, id_api: 1, nombre_abreviado: "J.Caceres", nombre: "Juan", apellido: "Caceres", posicion: "MED", peso: "80", altura: "1,81", foto: nil, foto_image: nil, nacionalidad: "Uruguay", fecha_nacimiento: "6/10/83", precio: 500, lesionado: false)
                                   
             ]
    var listaJugadores = ViewControllerPickTeam.listaOriginal
    
//    var tag0 = 0
//    var tag1 = 1
//    var tag2 = 2
//    var tag3 = 3
//    var tag4 = 4
//    var tag5 = 5
//    var tag6 = 6
//    var tag7 = 7
//    var tag8 = 8
//    var tag9 = 9
//    var tag10 = 10
//    var tag11 = 11
//    var tag12 = 12
//    var tag13 = 13
//    var tag14 = 14
    
    var tag = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14]
    
    static var index: Int? = nil
    static var busqueda: String? = nil
    override func viewDidLoad() {
        super.viewDidLoad()
        
        objetoTraido = ViewControllerBuscarJugadores.objeto_jugador
        
        if ViewControllerPickTeam.seleccion {
            if String((objetoTraido?.posicion)!) == String(listaJugadores[ViewControllerBuscarJugadores.index!].posicion){
                listaJugadores[ViewControllerBuscarJugadores.index!] = objetoTraido!
                loadView()
            }
            else{
                self.toastError(message: "No puedes cambiar a un \(listaJugadores[ViewControllerBuscarJugadores.index!].posicion) por un \(objetoTraido?.posicion ?? "")", font: .systemFont(ofSize: 12.0))
                
            }
        }
        
        labelGoalKeeper1.text = listaJugadores[0].apellido
        labelEquipo1.text = listaJugadores[0].equipo
        remera1.image = UIImage(named: hashmapRemeras[listaJugadores[0].equipo!]!)
        

        labelDef1.text = listaJugadores[1].apellido
        labelEquipo2.text = listaJugadores[1].equipo
        remera2.image = UIImage(named: hashmapRemeras[listaJugadores[1].equipo!]!)
        
        labelDef2.text = listaJugadores[2].apellido
        labelEquipo3.text = listaJugadores[2].equipo
        remera3.image = UIImage(named: hashmapRemeras[listaJugadores[2].equipo!]!)
        
        labelDef3.text = listaJugadores[3].apellido
        labelEquipo4.text = listaJugadores[3].equipo
        remera4.image = UIImage(named: hashmapRemeras[listaJugadores[3].equipo!]!)
        
        labelDef4.text = listaJugadores[4].apellido
        labelEquipo5.text = listaJugadores[4].equipo
        remera5.image = UIImage(named: hashmapRemeras[listaJugadores[4].equipo!]!)
        
        labelMid1.text = listaJugadores[5].apellido
        labelEquipo6.text = listaJugadores[5].equipo
        remera6.image = UIImage(named: hashmapRemeras[listaJugadores[5].equipo!]!)
        
        labelMid2.text = listaJugadores[6].apellido
        labelEquipo7.text = listaJugadores[6].equipo
        remera7.image = UIImage(named: hashmapRemeras[listaJugadores[6].equipo!]!)
        
        labelMid3.text = listaJugadores[7].apellido
        labelEquipo8.text = listaJugadores[7].equipo
        remera8.image = UIImage(named: hashmapRemeras[listaJugadores[7].equipo!]!)
        
        labelDelant1.text = listaJugadores[8].apellido
        labelEquipo9.text = listaJugadores[8].equipo
        remera9.image = UIImage(named: hashmapRemeras[listaJugadores[8].equipo!]!)
        
        labelDelant2.text = listaJugadores[9].apellido
        labelEquipo10.text = listaJugadores[9].equipo
        remera10.image = UIImage(named: hashmapRemeras[listaJugadores[9].equipo!]!)
        
        labelDelant3.text = listaJugadores[10].apellido
        labelEquipo11.text = listaJugadores[10].equipo
        remera11.image = UIImage(named: hashmapRemeras[listaJugadores[10].equipo!]!)
        
        labelSup1.text = listaJugadores[11].apellido
        labelEquipo12.text = listaJugadores[11].equipo
        remera12.image = UIImage(named: hashmapRemeras[listaJugadores[11].equipo!]!)
        
        labelSup2.text = listaJugadores[12].apellido
        labelEquipo13.text = listaJugadores[12].equipo
        remera13.image = UIImage(named: hashmapRemeras[listaJugadores[12].equipo!]!)
        
        labelSup3.text = listaJugadores[13].apellido
        labelEquipo14.text = listaJugadores[13].equipo
        remera14.image = UIImage(named: hashmapRemeras[listaJugadores[13].equipo!]!)
        
        labelSup4.text = listaJugadores[14].apellido
        labelEquipo15.text = listaJugadores[14].equipo
        remera15.image = UIImage(named: hashmapRemeras[listaJugadores[14].equipo!]!)
        
        
        
        
        
        self.goalkeeperTitular.tag = tag[0]
        
        self.defense1Titular.tag = tag[1]
        self.defense2Titular.tag = tag[2]
        self.defense3Titular.tag = tag[3]
        self.defense4Titular.tag = tag[4]
        
        self.midfielder1Titular.tag = tag[5]
        self.midfielder2Titular.tag = tag[6]
        self.midfielder3Titular.tag = tag[7]

        
        self.striker1Titular.tag = tag[8]
        self.striker2Titular.tag = tag[9]
        self.striker3Titular.tag = tag[10]
        
        self.goalkeeperSuplente.tag = tag[11]
        self.defense5Suplente.tag = tag[12]
        self.midfielder4Suplente.tag = tag[13]
        self.midfielder5Suplente.tag = tag[14]
        
        
        
        
        stackViewSuplentes.backgroundColor = UIColor (red: 0.5, green: 0.5, blue: 0.5, alpha: 0.7)
        let longPressGesture = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture.minimumPressDuration = 1
        longPressGesture.delegate = self
        
        let longPressGesture2 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture2.minimumPressDuration = 1
        longPressGesture2.delegate = self
       
        let longPressGesture3 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture3.minimumPressDuration = 1
        longPressGesture3.delegate = self
        
        let longPressGesture4 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture4.minimumPressDuration = 1
        longPressGesture4.delegate = self
        
        let longPressGesture5 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture5.minimumPressDuration = 1
        longPressGesture5.delegate = self
        
        let longPressGesture6 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture6.minimumPressDuration = 1
        longPressGesture6.delegate = self
        
        let longPressGesture7 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture7.minimumPressDuration = 1
        longPressGesture7.delegate = self
        
        let longPressGesture8 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture8.minimumPressDuration = 1
        longPressGesture8.delegate = self
        
        let longPressGesture9 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture9.minimumPressDuration = 1
        longPressGesture9.delegate = self
        
        let longPressGesture10 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture10.minimumPressDuration = 1
        longPressGesture10.delegate = self
        
        let longPressGesture11 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture11.minimumPressDuration = 1
        longPressGesture11.delegate = self
        
        let longPressGesture12 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture12.minimumPressDuration = 1
        longPressGesture12.delegate = self
        
        let longPressGesture13 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture13.minimumPressDuration = 1
        longPressGesture13.delegate = self
        
        let longPressGesture14 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture14.minimumPressDuration = 1
        longPressGesture14.delegate = self
        
        let longPressGesture15 = UILongPressGestureRecognizer(target: self, action: #selector(longpressed))
        longPressGesture15.minimumPressDuration = 1
        longPressGesture15.delegate = self
        
        self.goalkeeperTitular.addGestureRecognizer(longPressGesture)
        self.defense1Titular.addGestureRecognizer(longPressGesture2)
        self.defense1Titular.addGestureRecognizer(longPressGesture3)
        self.defense2Titular.addGestureRecognizer(longPressGesture4)
        self.defense3Titular.addGestureRecognizer(longPressGesture5)
        self.defense4Titular.addGestureRecognizer(longPressGesture6)
        self.defense5Suplente.addGestureRecognizer(longPressGesture7)
        self.midfielder1Titular.addGestureRecognizer(longPressGesture8)
        self.midfielder2Titular.addGestureRecognizer(longPressGesture9)
        self.midfielder3Titular.addGestureRecognizer(longPressGesture10)
        self.midfielder4Suplente.addGestureRecognizer(longPressGesture11)
        self.midfielder5Suplente.addGestureRecognizer(longPressGesture12)
        self.striker1Titular.addGestureRecognizer(longPressGesture13)
        self.striker2Titular.addGestureRecognizer(longPressGesture14)
        self.striker3Titular.addGestureRecognizer(longPressGesture15)
        
    }
    
    
    
    
    @objc func longpressed (gestureRecognizer: UILongPressGestureRecognizer) {
        if gestureRecognizer.state == .began {
            ViewControllerPickTeam.index = gestureRecognizer.view?.tag
            ViewControllerPickTeam.busqueda = listaJugadores[gestureRecognizer.view!.tag].posicion
            
        
        let storyboard = self.storyboard?.instantiateViewController(withIdentifier: "ViewControllerBuscarJugadores") as! ViewControllerBuscarJugadores
            self.navigationController?.pushViewController(storyboard, animated: true)
            
        }
    }
    static var seleccion = false
    
    
    var objetoTraido: Jugadores? = nil
    
    var flag = 0;
    // Constraints para actualizar programaticamente
    @IBOutlet weak var constraintIzquierdaMidfielder: NSLayoutConstraint!
    
    @IBOutlet weak var constraintIzquierdaStriker: NSLayoutConstraint!
    @IBOutlet weak var constraintDerechaStriker: NSLayoutConstraint!
    @IBOutlet weak var constraintDerechaMidfielder: NSLayoutConstraint!
    
    @IBOutlet weak var constraintDerechaDefender: NSLayoutConstraint!
    @IBOutlet weak var constraintIzquierdaDefender: NSLayoutConstraint!
    
    // TITULARES
    @IBOutlet weak var goalkeeperTitular: UIStackView!
    
    @IBOutlet weak var defense1Titular: UIStackView!
    @IBOutlet weak var defense2Titular: UIStackView!
    @IBOutlet weak var defense3Titular: UIStackView!
    @IBOutlet weak var defense4Titular: UIStackView!
    
    @IBOutlet weak var midfielder1Titular: UIStackView!
    @IBOutlet weak var midfielder2Titular: UIStackView!
    @IBOutlet weak var midfielder3Titular: UIStackView!
    
    @IBOutlet weak var striker1Titular: UIStackView!
    @IBOutlet weak var striker2Titular: UIStackView!
    @IBOutlet weak var striker3Titular: UIStackView!
    
    // SUPLENTES
    @IBOutlet weak var goalkeeperSuplente: UIStackView!
    @IBOutlet weak var defense5Suplente: UIStackView!
    @IBOutlet weak var midfielder4Suplente: UIStackView!
    @IBOutlet weak var midfielder5Suplente: UIStackView!
    
    var temp = UIStackView()
    let constantConstraint = CGFloat(45)
    let constantConstraintResta = CGFloat(20)

    // STACKVIEWS
    @IBOutlet weak var stackViewArqueroTitular: UIStackView!
    @IBOutlet weak var stackViewDefensasTitulares: UIStackView!
    @IBOutlet weak var stackViewMidfieldersTitulares: UIStackView!
    @IBOutlet weak var stackViewStrikersTitulares: UIStackView!
    @IBOutlet weak var stackViewSuplentes: UIStackView!
    @IBOutlet weak var stackInfo: UIStackView!
    
    var posicion = ""
    var primerJugadorPresionado = ""
    var jugadorTemp = UIStackView()
    var defenseCounter = 4
    var midfielderCounter = 3
    var strikerCounter = 3
    
    
    @IBOutlet weak var labelGoalKeeper1: UILabel!
    
    @IBOutlet weak var labelEquipo1: UILabel!
    
    
    @IBOutlet weak var labelDef1: UILabel!
    
    @IBOutlet weak var labelEquipo2: UILabel!
    
    @IBOutlet weak var labelDef2: UILabel!
    
    @IBOutlet weak var labelEquipo3: UILabel!
    
    
    @IBOutlet weak var labelDef3: UILabel!
    
    @IBOutlet weak var labelEquipo4: UILabel!
    
    @IBOutlet weak var labelDef4: UILabel!
    
    @IBOutlet weak var labelEquipo5: UILabel!
    
    @IBOutlet weak var labelMid1: UILabel!
    
    @IBOutlet weak var labelEquipo6: UILabel!
    
    
    @IBOutlet weak var labelMid2: UILabel!
    
    @IBOutlet weak var labelEquipo7: UILabel!
    
    @IBOutlet weak var labelMid3: UILabel!
    
    @IBOutlet weak var labelEquipo8: UILabel!
    
    @IBOutlet weak var labelDelant1: UILabel!
    
    @IBOutlet weak var labelEquipo9: UILabel!
    @IBOutlet weak var labelDelant2: UILabel!
    
    @IBOutlet weak var labelEquipo10: UILabel!
    @IBOutlet weak var labelDelant3: UILabel!
    
    @IBOutlet weak var labelEquipo11: UILabel!
    
    @IBOutlet weak var labelSup1: UILabel!
    
    @IBOutlet weak var labelEquipo12: UILabel!
    
    @IBOutlet weak var labelSup2: UILabel!
    
    @IBOutlet weak var labelEquipo13: UILabel!
    @IBOutlet weak var labelSup3: UILabel!
    
    @IBOutlet weak var labelEquipo14: UILabel!
    @IBOutlet weak var labelSup4: UILabel!
    
    @IBOutlet weak var labelEquipo15: UILabel!
    
    
    @IBOutlet weak var remera1: UIImageView!
    
    
    @IBOutlet weak var remera2: UIImageView!
    
    
    @IBOutlet weak var remera3: UIImageView!
    
    
    @IBOutlet weak var remera4: UIImageView!
    
    @IBOutlet weak var remera5: UIImageView!
    
    @IBOutlet weak var remera6: UIImageView!
    
    @IBOutlet weak var remera7: UIImageView!
    
    @IBOutlet weak var remera8: UIImageView!
    
    @IBOutlet weak var remera9: UIImageView!
    
    @IBOutlet weak var remera10: UIImageView!
    
    @IBOutlet weak var remera11: UIImageView!
    
    @IBOutlet weak var remera12: UIImageView!
    
    @IBOutlet weak var remera13: UIImageView!
    
    @IBOutlet weak var remera14: UIImageView!
    
    @IBOutlet weak var remera15: UIImageView!
    
    
    
    
    func toastError(message : String, font: UIFont) {
            let toastLabel = UILabel(frame: CGRect(x: self.view.frame.size.width/2 - 135, y: self.view.frame.size.height-130, width: 260, height: 35))
            toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.6)
            toastLabel.textColor = UIColor.white
            toastLabel.font = font
            toastLabel.textAlignment = .center;
            toastLabel.text = message
            toastLabel.alpha = 1.0
            toastLabel.layer.cornerRadius = 10;
            toastLabel.clipsToBounds  =  true
            self.view.addSubview(toastLabel)
            UIView.animate(withDuration: 3, delay: 1, options: .curveEaseOut, animations: {
                 toastLabel.alpha = 0.0
            }, completion: {(isCompleted) in
                toastLabel.removeFromSuperview()
            })
    }
    
//    @objc func stackViewTapped() {
//               // Establece el color de fondo del UIStackView
//               stackViewArqueroTitular.backgroundColor = UIColor.gray
//
//               // Deshabilita la interacción del UIStackView
//               stackViewArqueroTitular.isUserInteractionEnabled = false
//           }

    func disableGestureTitulares(){
        stackViewArqueroTitular.isUserInteractionEnabled = false
        stackViewDefensasTitulares.isUserInteractionEnabled = false
        stackViewMidfieldersTitulares.isUserInteractionEnabled = false
        stackViewStrikersTitulares.isUserInteractionEnabled = false
        stackViewArqueroTitular.backgroundColor = UIColor (red: 0.5, green: 0.5, blue: 0.5, alpha: 0.7)
        stackViewDefensasTitulares.backgroundColor = UIColor (red: 0.5, green: 0.5, blue: 0.5, alpha: 0.7)
        stackViewMidfieldersTitulares.backgroundColor = UIColor (red: 0.5, green: 0.5, blue: 0.5, alpha: 0.7)
        stackViewStrikersTitulares.backgroundColor = UIColor (red: 0.5, green: 0.5, blue: 0.5, alpha: 0.7)
        stackViewSuplentes.backgroundColor = UIColor .clear
        stackViewSuplentes.isUserInteractionEnabled = true
        }
    
    func enableGestureTitulares(){
        stackViewArqueroTitular.isUserInteractionEnabled = true
        stackViewDefensasTitulares.isUserInteractionEnabled = true
        stackViewMidfieldersTitulares.isUserInteractionEnabled = true
        stackViewStrikersTitulares.isUserInteractionEnabled = true
        stackViewArqueroTitular.backgroundColor = UIColor .clear
        stackViewDefensasTitulares.backgroundColor = UIColor .clear
        stackViewMidfieldersTitulares.backgroundColor = UIColor .clear
        stackViewStrikersTitulares.backgroundColor = UIColor .clear
        stackViewSuplentes.backgroundColor = UIColor (red: 0.5, green: 0.5, blue: 0.5, alpha: 0.7)
        stackViewSuplentes.isUserInteractionEnabled = false
        }
    
    @IBAction func goalkeeperTitular(_ sender: Any) {
        print("gk titular")
        flag += 1
        print("supuesto flag = 1", flag)
        posicion = "arq"
        if(flag == 1){
            setPosicion(posicion)
            setJugador(goalkeeperTitular)
            disableGestureTitulares()
        }
        print(flag)
        //var primerJugadorPresionado = getJugador()
        if(flag == 2){
            //temp = goalkeeperTitular
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &goalkeeperTitular, posicion)
            /*stackViewSuplentes.removeArrangedSubview(goalkeeperTitular)
            stackViewSuplentes.addArrangedSubview(goalkeeperSuplente)
            stackViewArqueroTitular.addArrangedSubview(goalkeeperTitular)*/
   
            //switchPlayers(&primerJugadorPresionado, &goalkeeperTitular, posicion)
            /*temp = goalkeeperSuplente
            goalkeeperSuplente = goalkeeperTitular
            goalkeeperTitular = temp*/
            /*goalkeeperTitular.addSubview(goalkeeperSuplente)// goalkeeperSuplente
            goalkeeperSuplente = temp*/
            
            //stackViewSuplentes.addSubview(goalkeeperTitular)
            //stackViewArqueroTitular.addSubview(goalkeeperSuplente)
            
            /*
              Funciona maso
            temp = goalkeeperTitular
            goalkeeperTitular.addSubview(goalkeeperSuplente)// goalkeeperSuplente
            goalkeeperSuplente = temp */
            //goalkeeperSuplente = temp
            flag = 0
            enableGestureTitulares()
        }
    }
    
    @IBAction func defense1Titular(_ sender: Any) {
        print("def1 titular")
        posicion = "def"
        flag += 1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(defense1Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            //temp = goalkeeperTitular
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &defense1Titular, posicion)
//            stackViewSuplentes.removeArrangedSubview(goalkeeperSuplente)
//            stackViewSuplentes.addArrangedSubview(goalkeeperTitular)
//            stackViewArqueroTitular.addArrangedSubview(goalkeeperSuplente)
//            temp = goalkeeperTitular
//            goalkeeperTitular = goalkeeperSuplente
//            goalkeeperSuplente = temp
            /*goalkeeperTitular.addSubview(goalkee
             perSuplente)// goalkeeperSuplente
            goalkeeperSuplente = temp*/
            
            //stackViewSuplentes.addSubview(goalkeeperTitular)
            //stackViewArqueroTitular.addSubview(goalkeeperSuplente)
            
            /*
              Funciona maso
            temp = goalkeeperTitular
            goalkeeperTitular.addSubview(goalkeeperSuplente)// goalkeeperSuplente
            goalkeeperSuplente = temp */
            //goalkeeperSuplente = temp
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func defense2Titular(_ sender: Any) {
        posicion = "def"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(defense2Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &defense2Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }


    }
    
    @IBAction func defense3Titular(_ sender: Any) {
        print("def3 titular")
        posicion = "def"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(defense3Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &defense3Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func defense4Titular(_ sender: Any) {
        print("def4 titular")
        posicion = "def"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(defense4Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &defense4Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }
    }
    
    @IBAction func midfielder1Titular(_ sender: Any) {
        print("mid1 titular")
        posicion = "mid"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(midfielder1Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &midfielder1Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func midfielder2Titular(_ sender: Any) {
        print("mid2 titular")
        posicion = "mid"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(midfielder2Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &midfielder2Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func midfielder3Titular(_ sender: Any) {
        print("mid3 titular")
        posicion = "mid"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(midfielder3Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &midfielder3Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func striker1Titular(_ sender: Any) {
        print("str1 titular")
        posicion = "str"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(striker1Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &striker1Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func striker2Titular(_ sender: Any) {
        print("str2 titular")
        posicion = "str"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(striker2Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &striker2Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func striker3Titular(_ sender: Any) {
        print("str3 titular")
        posicion = "str"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(striker3Titular)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &striker3Titular, posicion)
            flag = 0
            enableGestureTitulares()
        }
    }
    
    @IBAction func goalkeeper2Sup(_ sender: Any) {
        print("gk2 suplente")
        posicion = "arq"
        flag += 1
        print("supuesto flag = 1", flag)
        if(flag == 1){
            setPosicion(posicion)
            setJugador(goalkeeperSuplente)
            disableGestureTitulares()
        }
        if(flag == 2){
            //temp = goalkeeperTitular
            //goalkeeperTitular.removeFromSuperview()
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &goalkeeperSuplente, posicion)
        
             
            /*stackViewArqueroTitular.removeArrangedSubview(goalkeeperTitular)
            stackViewArqueroTitular.addArrangedSubview(goalkeeperSuplente)
            stackViewSuplentes.addArrangedSubview(goalkeeperTitular)*/
            //stackViewSuplentes.addSubview(goalkeeperTitular)
            
            
            
            //goalkeeperSuplente = temp
            //var primerJugadorPresionado = getJugador()

            //switchPlayers(&primerJugadorPresionado, &goalkeeperSuplente, posicion)
            /*temp = goalkeeperTitular
            goalkeeperTitular = goalkeeperSuplente
            goalkeeperSuplente = temp*/
            // goalkeeperSuplente
            //goalkeeperTitular//.removeArrangedSubview(goalkeeperTitular)
            //goalkeeperTitular.removeFromSuperview()

            //goalkeeperSuplente.addSubview(temp)
            //goalkeeperSuplente = temp

            /*
             Funciona maso
            temp = goalkeeperTitular
            goalkeeperTitular.addSubview(goalkeeperSuplente)// goalkeeperSuplente
            goalkeeperSuplente = temp
             */
            /*goalkeeperSuplente.addArrangedSubview(goalkeeperTitular)
            goalkeeperSuplente.removeFromSuperview()
            
            goalkeeperTitular.addArrangedSubview(goalkeeperSuplente)
            goalkeeperTitular.removeFromSuperview()*/
            //goalkeeperSuplente = temp
            flag = 0
            enableGestureTitulares()
        }
    }
    
    @IBAction func defense5Sup(_ sender: UIStackView) {
        print("def5 suplente")
        posicion = "def"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(defense5Suplente)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &defense5Suplente, posicion)
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func midfielder4Sup(_ sender: Any) {
        print("mid4 suplente")
        posicion = "mid"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(midfielder4Suplente)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &midfielder4Suplente, posicion)
            flag = 0
            enableGestureTitulares()
        }

    }
    
    @IBAction func midfielder5Sup(_ sender: Any) {
        print("mid5 suplente")
        posicion = "mid"
        flag+=1
        if(flag == 1){
            setPosicion(posicion)
            setJugador(midfielder5Suplente)
            disableGestureTitulares()
        }
        print(flag)
        if(flag == 2){
            var primerJugadorPresionado = getJugador()
            switchPlayers(&primerJugadorPresionado, &midfielder5Suplente, posicion)
            flag = 0
            enableGestureTitulares()
        }

        
    }
    
    func switchPlayers(_ jugador: inout UIStackView, _ jugador2: inout UIStackView, _ posicion: String) {
        //var jugadorCopia = jugador
        //var jugadorCopia2 = jugador2
        
//        var temp2 = jugador.tag
//        jugador.tag = jugador2.tag
//        jugador2.tag = temp2
        var tag2 = tag
        var temp2: Int? = nil
        
        for i in tag {
            if i == jugador.tag{
                temp2 = jugador.tag
            }
        }
        
        
        tag2[tag.firstIndex(of: temp2!)!] = jugador2.tag
        
        tag2[tag.firstIndex(of: jugador2.tag)!] = temp2!
        
        tag = tag2
        
        
        print("Posicion primer jugador presionado:", getPosicion(), "Posicion segundo jugador presionado:", posicion)
        if posicion == "arq" && getPosicion() == "arq"{
            stackViewArqueroTitular.removeArrangedSubview(jugador)
            stackViewArqueroTitular.addArrangedSubview(jugador2)
            stackViewSuplentes.addArrangedSubview(jugador)
            /*temp = jugador
            jugador = jugador2
            jugador2 = temp*/
            
        } else if getPosicion() == "def" && posicion != "arq" {
            stackViewDefensasTitulares.removeArrangedSubview(jugador)
            constraintIzquierdaDefender.constant = constraintIzquierdaDefender.constant + constantConstraint
            constraintDerechaDefender.constant = constraintDerechaDefender.constant + constantConstraint
            if posicion == "mid" {
                defenseCounter -= 1
                midfielderCounter += 1
                if defenseCounter <= 2 {
                    print("no pueden haber menos de 3 defensas")
                    defenseCounter += 1
                    midfielderCounter -= 1
                    constraintIzquierdaDefender.constant = constraintIzquierdaDefender.constant - constantConstraint
                    constraintDerechaDefender.constant = constraintDerechaDefender.constant - constantConstraint
                    stackViewDefensasTitulares.addArrangedSubview(jugador)
                }else{
                    print("Defense tit: ",defenseCounter)
                    print("Midfielder tit: ",midfielderCounter)
                    stackViewMidfieldersTitulares.addArrangedSubview(jugador2)
                    constraintDerechaMidfielder.constant = constraintDerechaMidfielder.constant - constantConstraint
                    constraintIzquierdaMidfielder.constant = constraintIzquierdaMidfielder.constant - constantConstraint
                    stackViewMidfieldersTitulares.distribution  = UIStackView.Distribution.fillEqually
                    stackViewSuplentes.addArrangedSubview(jugador)

                }
            } else if posicion == "str" {
                defenseCounter -= 1
                strikerCounter += 1
                if defenseCounter <= 2 {
                    print("no pueden haber menos de 3 defensas")
                    defenseCounter += 1
                    strikerCounter -= 1
                    constraintIzquierdaDefender.constant = constraintIzquierdaDefender.constant - constantConstraint
                    constraintDerechaDefender.constant = constraintDerechaDefender.constant - constantConstraint
                    stackViewDefensasTitulares.addArrangedSubview(jugador)
                }else{
                    print("Defense tit: ",defenseCounter)
                    print("Striker tit: ",strikerCounter)
                    stackViewStrikersTitulares.addArrangedSubview(jugador2)
                    constraintDerechaStriker.constant = constraintDerechaStriker.constant - constantConstraint
                    constraintIzquierdaStriker.constant = constraintIzquierdaStriker.constant - constantConstraint
                    stackViewStrikersTitulares.distribution  = UIStackView.Distribution.fillEqually
                    stackViewSuplentes.addArrangedSubview(jugador)

                }
            } else {
                stackViewDefensasTitulares.addArrangedSubview(jugador2)
                constraintIzquierdaDefender.constant = constraintIzquierdaDefender.constant - constantConstraint
                constraintDerechaDefender.constant = constraintDerechaDefender.constant - constantConstraint
                stackViewSuplentes.addArrangedSubview(jugador)

            }
            //stackViewDefensasTitulares.removeArrangedSubview(jugador)
            //stackViewDefensasTitulares.addArrangedSubview(jugador2)
            //stackViewSuplentes.addArrangedSubview(jugador)     ESTE ESTABA BIEN
            /*temp = jugador
            jugador = jugador2
            jugador2 = temp*/
        } else if getPosicion() == "mid" && posicion != "arq" {
            stackViewMidfieldersTitulares.removeArrangedSubview(jugador)
            constraintDerechaMidfielder.constant = constraintDerechaMidfielder.constant + constantConstraint
            constraintIzquierdaMidfielder.constant = constraintIzquierdaMidfielder.constant + constantConstraint
            if posicion == "str" {
                midfielderCounter -= 1
                strikerCounter += 1
                if midfielderCounter <= 1{
                    print("no pueden haber menos de 2 mediocampistas")
                    midfielderCounter += 1
                    strikerCounter -= 1
                    constraintDerechaMidfielder.constant = constraintDerechaMidfielder.constant - constantConstraint
                    constraintIzquierdaMidfielder.constant = constraintIzquierdaMidfielder.constant - constantConstraint
                    stackViewMidfieldersTitulares.addArrangedSubview(jugador)
                } else{
                    print("Midfielders tit: ",midfielderCounter)
                    print("Strikers tit: ",strikerCounter)
                    stackViewStrikersTitulares.addArrangedSubview(jugador2)
                    constraintDerechaStriker.constant = constraintDerechaStriker.constant - constantConstraint
                    constraintIzquierdaStriker.constant = constraintIzquierdaStriker.constant - constantConstraint
                    stackViewStrikersTitulares.distribution  = UIStackView.Distribution.fillEqually
                    stackViewSuplentes.addArrangedSubview(jugador)
                }
            } else if posicion == "def" {
                midfielderCounter -= 1
                defenseCounter += 1
                if midfielderCounter <= 1{
                    print("no pueden haber menos de 2 mediocampistas")
                    midfielderCounter += 1
                    defenseCounter -= 1
                    constraintDerechaMidfielder.constant = constraintDerechaMidfielder.constant - constantConstraint
                    constraintIzquierdaMidfielder.constant = constraintIzquierdaMidfielder.constant - constantConstraint
                    stackViewMidfieldersTitulares.addArrangedSubview(jugador)
                }else{
                    print("Midfielders tit: ",midfielderCounter)
                    print("Defense tit: ",defenseCounter)
                    stackViewDefensasTitulares.addArrangedSubview(jugador2)
                    constraintDerechaDefender.constant = constraintDerechaDefender.constant - constantConstraint
                    constraintIzquierdaDefender.constant = constraintIzquierdaDefender.constant - constantConstraint
                    stackViewDefensasTitulares.distribution  = UIStackView.Distribution.fillEqually
                    stackViewSuplentes.addArrangedSubview(jugador)

                }
                
            } else {
                stackViewMidfieldersTitulares.addArrangedSubview(jugador2)
                constraintIzquierdaMidfielder.constant = constraintIzquierdaMidfielder.constant - constantConstraint
                constraintDerechaMidfielder.constant = constraintDerechaMidfielder.constant - constantConstraint
                stackViewSuplentes.addArrangedSubview(jugador)

            }
            //stackViewSuplentes.addArrangedSubview(jugador)
            /*temp = jugador
            jugador = jugador2
            jugador2 = temp*/
        } else if getPosicion() == "str" && posicion != "arq" {
            stackViewStrikersTitulares.removeArrangedSubview(jugador)
            constraintDerechaStriker.constant = constraintDerechaStriker.constant + constantConstraint
            constraintIzquierdaStriker.constant = constraintIzquierdaStriker.constant + constantConstraint
            if(posicion == "mid") {
                strikerCounter -= 1
                midfielderCounter += 1
                if strikerCounter < 1 {
                    print("no pueden haber menos de 1 delantero")
                    strikerCounter += 1
                    midfielderCounter -= 1
                    constraintDerechaStriker.constant = constraintDerechaStriker.constant - constantConstraint
                    constraintIzquierdaStriker.constant = constraintIzquierdaStriker.constant - constantConstraint
                    stackViewStrikersTitulares.addArrangedSubview(jugador)
                }else{
                    print("Strikers tit: ",strikerCounter)
                    print("Midfielders tit: ",midfielderCounter)
                    stackViewMidfieldersTitulares.addArrangedSubview(jugador2)
                    constraintDerechaMidfielder.constant = constraintDerechaMidfielder.constant - constantConstraint
                    constraintIzquierdaMidfielder.constant = constraintIzquierdaMidfielder.constant - constantConstraint
                    stackViewMidfieldersTitulares.distribution  = UIStackView.Distribution.fillEqually
                    stackViewSuplentes.addArrangedSubview(jugador)
                }
            } else if posicion == "def" {
                strikerCounter -= 1
                defenseCounter += 1
                if strikerCounter < 1 {
                    print("no pueden haber menos de 1 delantero")
                    strikerCounter += 1
                    defenseCounter -= 1
                    constraintDerechaMidfielder.constant = constraintDerechaMidfielder.constant - constantConstraint
                    constraintIzquierdaMidfielder.constant = constraintIzquierdaMidfielder.constant - constantConstraint
                    stackViewStrikersTitulares.addArrangedSubview(jugador)
                }else{
                    print("Striker tit: ",strikerCounter)
                    print("Defense tit: ",defenseCounter)
                    stackViewDefensasTitulares.addArrangedSubview(jugador2)
                    constraintDerechaDefender.constant = constraintDerechaDefender.constant - constantConstraint
                    constraintIzquierdaDefender.constant = constraintIzquierdaDefender.constant - constantConstraint
                    stackViewDefensasTitulares.distribution  = UIStackView.Distribution.fillEqually
                    stackViewSuplentes.addArrangedSubview(jugador)
                }
                
            } else {
                stackViewStrikersTitulares.addArrangedSubview(jugador2)
                constraintIzquierdaStriker.constant = constraintIzquierdaStriker.constant - constantConstraint
                constraintDerechaStriker.constant = constraintDerechaStriker.constant - constantConstraint
                stackViewSuplentes.addArrangedSubview(jugador)
            }
            //stackViewSuplentes.addArrangedSubview(jugador)
            /*temp = jugador
            jugador = jugador2
            jugador2 = temp*/
        } else{
            print("nada")
        }
        
        
    }
    
    
    
    func setPosicion(_ posicion: String){
        self.primerJugadorPresionado = posicion
    }
           
    func getPosicion() -> String{
        return primerJugadorPresionado
    }
    
    func setJugador(_ jugador: UIStackView){
        self.jugadorTemp = jugador
    }
    
    func getJugador() -> UIStackView{
        return jugadorTemp
    }
    
}

//
//  BuscarJugadoresModel.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-11.
//

import Foundation

struct Jugadores: Decodable {
    
    //LET de los datos que se van a traer
    
    let id: Int
    let nombre_abreviado: String
    let posicion: String
    let peso: String
    let altura: String
    let nacionalidad: String
    let precio: Int
    let equipo: String?
    
}


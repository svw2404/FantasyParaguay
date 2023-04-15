//
//  BuscarJugadoresModel.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-11.
//

import Foundation

struct Jugadores: Codable {
    
    //LET de los datos que se van a traer
    let equipo: String?
    let id: Int
    let id_api: Int
    let nombre_abreviado: String
    let nombre: String
    let apellido: String
    let posicion: String
    let peso: String
    let altura: String
    let foto: String?
    let foto_image: String?
    let nacionalidad: String
    let fecha_nacimiento: String
    let precio: Int
    let lesionado: String?
    
}



//
//  ResultadosModel.swift
//  FantasyParaguay
//
//  Created by Alan Benitez on 2023-03-30.
//

import Foundation


struct Partidos: Codable {
    
    let equipo_local: String
    let equipo_visitante: String
    let fecha: String
    let goles_local: Int
    let goles_visitane: Int
    let equipo_local_imagen: String
    let equipo_visitante_imagen: String
}

struct Info: Codable {
    
    //info partido - campos
    
}

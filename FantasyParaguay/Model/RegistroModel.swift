//
//  RegistroModel.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-11.
//

import Foundation

struct RegistroResponse: Codable {
    let token: String
    let id: Int
    let email: String
    let genero: String
    let fecha_nacimiento: String
    let nro_telefono: String
    let full_name: String
    
}

struct Registro: Codable {
    let email: String
    let password: String
    let genero: String
    let fecha_nacimiento: String
    let nro_telefono: String
    let full_name: String
}



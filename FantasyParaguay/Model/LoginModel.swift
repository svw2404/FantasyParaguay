//
//  LoginModel.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-11.
//

import Foundation

struct LoginResponse: Codable {
    let token: String
    let id: Int
    let full_name: String
    let fecha_nacimiento: String
    let email: String
    let nro_telefono: String
    let genero: String
}


struct Login: Codable {
    let username: String
    let password: String
}


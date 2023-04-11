//
//  LoginModel.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-11.
//

import Foundation

struct LoginResponse: Decodable {
    let token: String,
    let status: String,
    let user: User?
}

struct User: Decodable {
    let name_surname: String,
    let fecha_nacimiento: String,
    let email: String,
    let nro_celular: String,
    let genero: String
    
    
    //todo lo que traer el user
}

struct Login: Decodable {
    let email: String,
    let contrasena: String
}


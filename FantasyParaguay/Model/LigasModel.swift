//
//  LigasModel.swift
//  FantasyParaguay
//
//  Created by Carlos Rey on 2023-04-13.
//

import Foundation

struct Liga: Codable {
    //LET de los datos que se van a traer
    let nombre: String
    let privado: Bool
}

struct InfoLigas: Codable {
    let nombre: String
    let privado: Bool
    let id: Int
}

struct Unirse: Codable {
    let liga: Int
}

struct UnirsePost: Codable {
    let id: Int
}

struct LigaPost: Codable {
    let nombre: String
    let privado: Bool
}

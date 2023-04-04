//
//  MODEL.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-03-31.
//

import Foundation

struct ToDo: Decodable {
    let response: [Matches]
    
}

struct Matches: Decodable {
    let goals: Stats
    let teams: Names
}

struct Stats: Decodable {
    let home: Int?
    let away: Int?
}

struct Names: Decodable {
    let home: Team1
    let away: Team2
}

struct Team1: Decodable {
    let name: String
}

struct Team2: Decodable {
    let name: String
}

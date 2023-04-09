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
    let fixture: Date
    let league: Round
}

struct Stats: Decodable {
    let home: Int?
    let away: Int?
}

struct Names: Decodable {
    let home: Team1
    let away: Team2
}

struct Date: Decodable {
    let date: String
    //2023-01-28T21:00:00+00:00
}

struct Round: Decodable {
    let round: String
    //Apertura - 1
}

struct Team1: Decodable {
    let name: String
}

struct Team2: Decodable {
    let name: String
}

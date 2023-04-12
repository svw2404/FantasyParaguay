//
//  ResetPassModel.swift
//  FantasyParaguay
//
//  Created by Sebas on 2023-04-12.
//

import Foundation

struct Password: Codable {
    let old_password: String
    let password: String
}

struct Status: Codable {
    let status: Bool
    let message: String
}



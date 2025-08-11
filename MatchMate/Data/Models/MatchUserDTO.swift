//
//  MatchUserDTO.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation

struct MatchUserResponseDTO: Decodable {
    let results: [MatchUserDTO]
    let info: PageInfo
}

struct MatchUserDTO: Decodable {
    let gender: String
    let name: Name
    let location: Location
    let email: String
    let dob: DOB
    let phone: String
    let cell: String
    let login: Login
    let picture: Picture

    struct Name: Decodable {
        let title: String
        let first: String
        let last: String
    }

    struct Location: Decodable {
        let city: String
        let state: String
        let country: String
    }

    struct DOB: Decodable {
        let age: Int
    }

    struct Login: Decodable {
        let uuid: String
    }

    struct Picture: Decodable {
        let large: String
        let medium: String
        let thumbnail: String
    }
}

struct PageInfo: Decodable {
    let seed: String
    let results: Int
    let page: Int
    let version: String
}

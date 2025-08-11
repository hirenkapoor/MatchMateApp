//
//  MatchUser.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation

struct MatchUser: Identifiable, Equatable {
    enum Status: String {
        case accepted
        case declined
        case none
    }

    let id: String 
    let name: String
    let age: Int
    let location: String
    let email: String
    let phone: String
    let imageUrl: String
    var status: Status
}

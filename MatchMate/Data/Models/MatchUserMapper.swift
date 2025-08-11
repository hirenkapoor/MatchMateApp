//
//  MatchUserMapper.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation

extension MatchUserDTO {
    func toDomain() -> MatchUser {
        MatchUser(
            id: login.uuid,
            name: "\(name.first) \(name.last)",
            age: dob.age,
            location: "\(location.city), \(location.country)",
            email: email,
            phone: phone,
            imageUrl: picture.large,
            status: .none
        )
    }
}

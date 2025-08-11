//
//  UpdateMatchStatusUseCase.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation

final class UpdateMatchStatusUseCase {
    private let repository: MatchRepository

    init(repository: MatchRepository) {
        self.repository = repository
    }

    func execute(id: String, status: MatchUser.Status) {
        repository.updateStatus(id: id, status: status)
    }
}

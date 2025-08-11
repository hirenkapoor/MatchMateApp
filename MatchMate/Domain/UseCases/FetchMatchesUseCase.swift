//
//  FetchMatchesUseCase.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation
import Combine

final class FetchMatchesUseCase {
    private let repository: MatchRepository

    init(repository: MatchRepository) {
        self.repository = repository
    }

    func execute(page: Int, results: Int) -> AnyPublisher<[MatchUser], Error> {
        repository.fetchMatches(page: page, results: results)
    }
}

//
//  MatchRepositoryImpl.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation
import Combine

protocol MatchRepository {
    func fetchMatches(page: Int, results: Int) -> AnyPublisher<[MatchUser], Error>
    func updateStatus(id: String, status: MatchUser.Status)
    func fetchCachedMatches() -> [MatchUser]
}

final class MatchRepositoryImpl: MatchRepository {
    private let networkService: NetworkServiceProtocol
    private let storageManager: MatchStorageManager

    init(
        networkService: NetworkServiceProtocol = NetworkService(),
        storageManager: MatchStorageManager = MatchStorageManager()
    ) {
        self.networkService = networkService
        self.storageManager = storageManager
    }

    func fetchMatches(page: Int, results: Int) -> AnyPublisher<[MatchUser], Error> {
        Future { [weak self] promise in
            guard let self else {
                promise(.failure(NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: ""])))
                return
            }

            Task {
                do {
                    let response = try await self.networkService.fetchMatches(page: page, results: results)
                    let users = response.results.map { $0.toDomain() }
                    self.storageManager.save(users: users)
                    promise(.success(users))
                } catch {
                    let cached = self.storageManager.fetchAll()
                    if !cached.isEmpty {
                        promise(.success(cached))
                    } else {
                        promise(.failure(error))
                    }
                }
            }
        }
        .receive(on: DispatchQueue.main)
        .eraseToAnyPublisher()
    }


    func updateStatus(id: String, status: MatchUser.Status) {
        storageManager.updateStatus(for: id, to: status)
    }

    func fetchCachedMatches() -> [MatchUser] {
        storageManager.fetchAll()
    }
}

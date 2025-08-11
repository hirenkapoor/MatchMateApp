//
//  NetworkService.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation

protocol NetworkServiceProtocol {
    func fetchMatches(page: Int, results: Int) async throws -> MatchUserResponseDTO
}

final class NetworkService: NetworkServiceProtocol {
    func fetchMatches(page: Int, results: Int) async throws -> MatchUserResponseDTO {
        let urlStr = "\(Constants.API.baseURL)?results=\(results)&page=\(page)"
        guard let url = URL(string: urlStr) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              200..<300 ~= httpResponse.statusCode else {
            throw URLError(.badServerResponse)
        }

        do {
            return try JSONDecoder().decode(MatchUserResponseDTO.self, from: data)
        } catch {
            print("❌ Decoding error: \(error.localizedDescription)")
            throw error
        }
    }
}


//
//  ErrorMapper.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation

struct ErrorMapper {
    static func map(_ error: Error) -> AppError {
        if let urlError = error as? URLError {
            switch urlError.code {
            case .notConnectedToInternet:
                return .noInternet
            case .timedOut:
                return .timeout
            default:
                return .unknown
            }
        }

        if error is DecodingError {
            return .decoding
        }

        return .unknown
    }
}

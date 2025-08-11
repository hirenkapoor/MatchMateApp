//
//  AppError.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation

enum AppError: LocalizedError {
    case noInternet
    case timeout
    case decoding
    case unknown

    var errorDescription: String? {
        switch self {
        case .noInternet:
            return Constants.ErrorMessages.noInternet
        case .timeout:
            return Constants.ErrorMessages.timeout
        case .decoding:
            return Constants.ErrorMessages.decoding
        case .unknown:
            return Constants.ErrorMessages.unknown
        }
    }
}

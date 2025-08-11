//
//  Constants.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation

enum Constants {
    
    enum API {
        static let baseURL = "https://randomuser.me/api/"
    }
    
    enum UI {
        static let appTitle = "MatchMate"
        static let acceptButton = "Accept"
        static let declineButton = "Decline"
        static let acceptedStatusText = "Member Accepted"
        static let declinedStatusText = "Member Declined"
        static let loadingText = "Loading more..."
        static let noMoreMatches = "No more matches"
        static let errorTitle = "Oops!"
        static let ok = "OK"
    }

    enum ErrorMessages {
        static let noInternet = "No Internet Connection"
        static let timeout = "Request Timed Out"
        static let decoding = "Failed to parse data"
        static let unknown = "Something went wrong"
        static let failedToSaveMatches = "Failed to save matches"
        static let failedToFetchMatches = "Failed to fetch"
        static let failedToUpdateStatus = "Failed to update status"
        static let fallbackToLocalCache = "API failed, trying local cache"
    }

    enum CoreData {
        static let containerName = "MatchMate"
    }

    enum Symbols {
        static let placeholderUser = "person.crop.circle"
    }
}

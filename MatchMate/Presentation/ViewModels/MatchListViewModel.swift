//
//  MatchListViewModel.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import Foundation
import Combine

struct IdentifiableError: Identifiable {
    let id = UUID()
    let message: String
}

final class MatchListViewModel: ObservableObject {
    @Published var matches: [MatchUser] = []
    @Published var isLoading = false
    @Published var alertError: IdentifiableError?
    @Published var hasMorePages = true

    private var currentPage = 1
    private let resultsPerPage = 10
    private var cancellables = Set<AnyCancellable>()

    private let fetchUseCase: FetchMatchesUseCase
    private let updateStatusUseCase: UpdateMatchStatusUseCase

    init(fetchUseCase: FetchMatchesUseCase,
         updateStatusUseCase: UpdateMatchStatusUseCase) {
        self.fetchUseCase = fetchUseCase
        self.updateStatusUseCase = updateStatusUseCase
    }

    func fetchInitialMatches() {
        currentPage = 1
        matches = []
        hasMorePages = true
        fetchMatches()
    }

    func fetchNextPageIfNeeded(currentItem: MatchUser?) {
        guard let item = currentItem else { return }
        let thresholdIndex = matches.index(matches.endIndex, offsetBy: -5)
        if matches.firstIndex(where: { $0.id == item.id }) == thresholdIndex {
            fetchMatches()
        }
    }

    func updateStatus(for user: MatchUser, to status: MatchUser.Status) {
        updateStatusUseCase.execute(id: user.id, status: status)
        if let index = matches.firstIndex(where: { $0.id == user.id }) {
            matches[index].status = status
        }
    }

    private func fetchMatches() {
        guard !isLoading && hasMorePages else { return }

        isLoading = true
        alertError = nil

        fetchUseCase.execute(page: currentPage, results: resultsPerPage)
            .sink(receiveCompletion: { [weak self] completion in
                guard let self = self else { return }
                self.isLoading = false
                if case let .failure(error) = completion {
                    self.alertError = IdentifiableError(message: error.localizedDescription)
                }
            }, receiveValue: { [weak self] users in
                guard let self = self else { return }
                if users.isEmpty {
                    self.hasMorePages = false
                } else {
                    self.matches.append(contentsOf: users)
                    self.currentPage += 1
                }
            })
            .store(in: &cancellables)
    }
}

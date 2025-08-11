//
//  AppDIContainer.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

final class AppDIContainer {

    let coreDataManager = CoreDataManager.shared
    lazy var storageManager = MatchStorageManager(coreDataManager: coreDataManager)
    lazy var networkService: NetworkServiceProtocol = NetworkService()

    lazy var matchRepository: MatchRepository = MatchRepositoryImpl(
        networkService: networkService,
        storageManager: storageManager
    )

    func makeFetchMatchesUseCase() -> FetchMatchesUseCase {
        FetchMatchesUseCase(repository: matchRepository)
    }

    func makeUpdateStatusUseCase() -> UpdateMatchStatusUseCase {
        UpdateMatchStatusUseCase(repository: matchRepository)
    }

    func makeMatchListViewModel() -> MatchListViewModel {
        MatchListViewModel(
            fetchUseCase: makeFetchMatchesUseCase(),
            updateStatusUseCase: makeUpdateStatusUseCase()
        )
    }
}

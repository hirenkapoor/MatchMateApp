//
//  MatchMateApp.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import SwiftUI

@main
struct MatchMateApp: App {
    let container = AppDIContainer()

    var body: some Scene {
        WindowGroup {
            let viewModel = container.makeMatchListViewModel()
            MatchListView(viewModel: viewModel)
        }
    }
}

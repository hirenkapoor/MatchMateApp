//
//  MatchListView.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import SwiftUI

struct MatchListView: View {
    @StateObject private var viewModel: MatchListViewModel

    init(viewModel: MatchListViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.matches) { user in
                        MatchCardView(
                            user: user,
                            onAccept: {
                                viewModel.updateStatus(for: user, to: .accepted)
                            },
                            onDecline: {
                                viewModel.updateStatus(for: user, to: .declined)
                            }
                        )
                        .onAppear {
                            viewModel.fetchNextPageIfNeeded(currentItem: user)
                        }
                    }

                    if viewModel.isLoading {
                        ProgressView(Constants.UI.loadingText)
                            .padding()
                    }

                    if !viewModel.hasMorePages && !viewModel.matches.isEmpty {
                        Text(Constants.UI.noMoreMatches)
                            .foregroundColor(.gray)
                            .padding()
                    }
                }
                .padding(.top)
            }
            .navigationTitle(Constants.UI.appTitle)
            .onAppear {
                viewModel.fetchInitialMatches()
            }
            .alert(item: $viewModel.alertError) { error in
                Alert(
                    title: Text(Constants.UI.errorTitle),
                    message: Text(error.message),
                    dismissButton: .default(Text(Constants.UI.ok))
                )
            }
        }
    }
}

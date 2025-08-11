//
//  MatchCardView.swift
//  MatchMate
//
//  Created by Kapoor Hiren on 07/08/25.
//

import SwiftUI
import Kingfisher

struct MatchCardView: View {
    let user: MatchUser
    let onAccept: () -> Void
    let onDecline: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                KFImage(URL(string: user.imageUrl))
                    .placeholder {
                        Image(systemName: Constants.Symbols.placeholderUser)
                            .resizable()
                            .scaledToFit()
                            .foregroundColor(.gray)
                    }
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 4) {
                    Text(user.name)
                        .font(.title2.bold())

                    Text("\(user.age) yrs")
                        .font(.subheadline)

                    Text(user.location)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }

                Spacer()
            }

            if user.status == .none {
                HStack {
                    Button(action: onAccept) {
                        Text(Constants.UI.acceptButton)
                    }
                    .buttonStyle(PrimaryButtonStyle(backgroundColor: .green))

                    Button(action: onDecline) {
                        Text(Constants.UI.declineButton)
                    }
                    .buttonStyle(PrimaryButtonStyle(backgroundColor: .red))
                }
            } else {
                Text(user.status == .accepted ? Constants.UI.acceptedStatusText : Constants.UI.acceptedStatusText)
                    .font(.headline)
                    .foregroundColor(user.status == .accepted ? .green : .red)
                    .padding(.top, 8)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
        .shadow(radius: 2)
        .padding(.horizontal)
    }
}

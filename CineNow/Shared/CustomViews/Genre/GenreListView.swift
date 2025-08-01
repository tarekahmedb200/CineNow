//
//  GenreListView.swift
//  CineNow
//
//  Created by tarek ahmed on 23/07/2025.
//

import Foundation
import SwiftUI

struct GenreListView: View {
    var genres: [String]

    // Use adaptive columns to automatically wrap
    let columns = [
        GridItem(.adaptive(minimum: 80), spacing: 10)
    ]

    var body: some View {
        LazyVGrid(columns: columns, alignment: .center, spacing: 5) {
            ForEach(genres, id: \.self) { genre in
                Text(genre)
                    .lineLimit(1)
                    .font(.subheadline)
                    .padding(.horizontal)
                    .padding(.vertical, 5)
                    .foregroundColor(.white)
                    .bold()
                    .background(
                        RoundedRectangle(cornerRadius: 15)
                            .fill(Color.gray.opacity(0.4))
                    )
            }
        }
        .frame(alignment:.leading)
    }
}




#Preview {
    GenreListView(genres: Array(
        Genre.mockGenreNames.prefix(5)
    ))
}

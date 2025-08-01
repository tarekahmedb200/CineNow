//
//  ReviewItemView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI
import Kingfisher


struct ReviewItemView: View {
    
    var review: Review
    
    var body: some View {
        
        VStack {
            HStack(alignment: .top,spacing: 20) {
                
                if let authorImagePath = review.authorDetails.getPosterURL(with: .w45) {
                    KFImage(authorImagePath)
                        .placeholder {
                            Rectangle()
                                .foregroundColor(.gray.opacity(0.3))
                                .overlay {
                                    Image(systemName: "photo")
                                        .foregroundColor(.gray)
                                }
                        }
                        .resizable()
                        .clipShape(Circle())
                        .frame(width: 40, height: 40)
                    
                }else {
                    Circle()
                        .foregroundColor(.gray.opacity(0.3))
                        .overlay {
                            Text(review.authorDetails.firstTwoCharactersOfUsername)
                        }
                        .frame(width: 40, height: 40)
                }
                
                VStack(alignment: .leading) {
                    Text(review.authorDetails.username)
                        .font(.headline)
                        .foregroundColor(.white)
                        .bold()
                    
                    Text(review.createAtModifedDate ?? Date(),format: .dateTime)
                        .font(.caption)
                        .lineLimit(1)
                        .foregroundColor(.white)
                    
                }
                
                
                Spacer()
                
                HStack {
                    
                    Text("\(review.authorDetails.rating ?? 0, specifier: "%.1f")")
                        .foregroundColor(.white)
                        .font(.caption)
                    
                    Image(systemName: "star.fill")
                        .foregroundColor(.yellow)
                        .font(.caption)
                }
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.black.opacity(0.5))
                .cornerRadius(4)
                
            }
            .padding()
            
            Text(review.content)
                .font(.title3)
                .bold()
                .foregroundStyle(.white)
                .padding()
        
        }
        .background(Color.appBackGround)
        .clipShape(RoundedRectangle(cornerSize: .init(width: 10, height: 10)))
    }
}

#Preview {
    ReviewItemView(review: Review.mockReviews[0])
        .background(Color.appBackGround)
}

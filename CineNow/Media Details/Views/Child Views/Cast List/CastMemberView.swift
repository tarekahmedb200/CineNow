//
//  CastMemverView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI
import Kingfisher

struct CastMemberView: View {
    
    var castMember: CastMember
    
    var body: some View {
        
        VStack(alignment: .center) {
            if let authorImagePath = castMember.getPosterURL(with: .w154) {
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
                    .frame(width: 100, height: 140)
                    .clipShape(RoundedRectangle(cornerSize: .init(width: 5, height: 5)))
                
            }else {
                Image(systemName: "person.crop.rectangle")
                    .font(.system(size: 60))
                    .foregroundColor(.gray)
                    .frame(width: 100, height: 140)
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 5))
            }
            
            Text(castMember.originalName)
                .font(.subheadline)
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(2)
                .foregroundColor(.white)
                .bold()
            
            Text(castMember.character)
                .font(.caption)
                .lineLimit(1)
                .foregroundColor(.white)
        }
        
    }
}

#Preview {
    CastMemberView(castMember: CastMember.mockCastMembers[0])
}

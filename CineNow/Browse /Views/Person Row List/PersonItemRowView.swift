//
//  PersonItemRowView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI
import Kingfisher

struct PersonItemRowView: View {
    
    var person: PersonItem
    
    var body: some View {
        
        HStack(alignment: .center,spacing: 15) {
            if let personImagePath = person.getProfileURL(with: .w185) {
                KFImage(personImagePath)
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
                    .padding(.vertical)
                
            }else {
                Image(systemName: "person.crop.rectangle")
                    .font(.system(size: 60))
                    .foregroundColor(.gray)
                    .frame(width: 100, height: 140)
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 5))
                    .padding(.vertical)
            }
            
           
            Text(person.originalName)
                .font(.headline)
                .fixedSize(horizontal: false, vertical: true)
                .lineLimit(2)
                .foregroundColor(.white)
                .bold()
            
            Spacer()
        }
        
    }
}

#Preview {
    PersonItemRowView(person: PersonItem.mockData[0])
        .background(Color.appBackGround)
}

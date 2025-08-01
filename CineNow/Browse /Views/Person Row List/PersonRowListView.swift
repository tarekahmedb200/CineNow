//
//  PersonRowListView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI

struct PersonRowListView: View {
    
    var persons: [PersonItem]
    var sectionName: SectionName
    var loadMore: () -> Void
    var itemSelected: (PersonItem) -> Void
    
    var body: some View {
        VStack {
            
            HStack {
                Text(sectionName.rawValue)
                    .font(.title)
                    .foregroundStyle(.white)
                    .bold()
                
                Spacer()
            }
            .padding(.horizontal)
            
            List {
                ForEach(Array(persons.enumerated()), id: \.element.id) { index, person in
                    PersonItemRowView(person: person)
                        .frame(height: 120)
                        .frame(maxWidth: .infinity)
                        .listRowBackground(Color.appBackGround)
                        .padding(.vertical)
                        .onAppear {
                            if index == persons.count - 1 {
                                loadMore()
                            }
                        }
                        .onTapGesture {
                            itemSelected(person)
                        }
                }
            }
            .listStyle(.grouped)
            .background(Color.appBackGround)
            .scrollContentBackground(.hidden)
            .frame(maxWidth: .infinity)
            
        }
        .background(Color.appBackGround)
    }
}

#Preview {
    PersonRowListView(persons: PersonItem.mockData, sectionName: .results) {
        
    } itemSelected:  { personItem in
        
    }
}

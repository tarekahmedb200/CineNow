//
//  ReviewlistView.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import SwiftUI

struct ReviewListView: View {

   @Binding var items: [Review]
   var sectionName: SectionName
   
   var body: some View {
       VStack {
           
           HStack {
               Text(sectionName.rawValue)
                   .font(.title)
                   .foregroundStyle(.white)
                   .bold()
               
               Spacer()
               
           }
           .padding()
           
           List(items) { review in
               ReviewItemView(review: review)
                   .listRowBackground(Color.appBackGround)
           }
           .listStyle(.grouped)
           .background(Color.appBackGround)
           .scrollContentBackground(.hidden)
       }
       .background(Color.appBackGround)
       
   }
}

#Preview {
   ReviewListView(items: .constant(Review.mockReviews), sectionName: .reviews)
}




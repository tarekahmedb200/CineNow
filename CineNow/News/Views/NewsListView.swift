//
//  NewsListView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import SwiftUI

struct NewsListView: View {

   @StateObject var viewModel = NewsViewModel()
   @State var navigationPath = NavigationPath()
    
   var body: some View {
       NavigationStack(path: $navigationPath) {
           GeometryReader { geometry in
               VStack {
                   
                   List(viewModel.articles) { article in
                       ArticleItemView(article: article)
                           .frame(width: geometry.size.width - 50)
                           .listRowBackground(Color.appBackGround)
                           .onTapGesture {
                               navigationPath.append(article)
                           }
                   }
                   .listStyle(.grouped)
                   .background(Color.appBackGround)
                   .scrollContentBackground(.hidden)
               }
               .background(Color.appBackGround)
           }
           .navigationTitle(Text("Latest News"))
           
           .navigationDestination(for: Article.self) { article in
               ArticleView(article: article)
           }
       }
      
   }
}

#Preview {
    NewsListView()
}




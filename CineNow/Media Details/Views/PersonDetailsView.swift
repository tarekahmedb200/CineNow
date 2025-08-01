//
//  PersonDetailsView.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation
import SwiftUI
import Kingfisher

struct PersonDetailsView: View {
    
    @StateObject var viewModel: PersonDetailsViewModel
    @Environment(\.dismiss) private var dismiss
    @Binding var navigationPath: NavigationPath
    
    var body: some View {
        
        GeometryReader { geometry in
            ScrollView {
                VStack(spacing: 20) {
                    
                    ZStack {
                        createHeaderBackGroundPoster()
                        createHeaderContent()
                    }
                    .ignoresSafeArea(edges: [.top,.leading, .trailing])
                    .frame(height: geometry.size.height * 0.7)
                    
                    getPersonBiography()
                    
                    MovieHorizontalGridListView(
                        items: $viewModel.personMovies,
                        sectionTitle: .personMovies,
                        showSeeAll: false)  { movieItem in
                            navigationPath.append(movieItem)
                        }
                    
                    TVShowHorizontalGridListView(
                        items: $viewModel.personTVShows,
                        sectionTitle: SectionName.personTVShows,
                        showSeeAll: false) { tvShow in
                            navigationPath.append(tvShow)
                        }
                    
                }
            }
            .navigationDestination(for: TVShowItem.self, destination: { tvShowItem in
                TVShowDetailsView(viewModel: TVShowDetailsViewModel(tvShowID: tvShowItem.id))
            })
            .navigationDestination(for: MovieItem.self, destination: { movieItem in
                MovieDetailsView(viewModel: MovieDetailsViewModel(movieID: movieItem.id), navigationPath: $navigationPath)
            })
            .navigationBarBackButtonHidden(true)
            .background(Color.appBackGround)
            .ignoresSafeArea(edges: [.top])
        }
        
        
        
    }
    
    
    fileprivate func getBackNavigationButton() -> some View {
        return HStack {
            Button(action: {
                dismiss()
            }) {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                        .font(.largeTitle)
                        .fontWeight(.medium)
                }
                .foregroundColor(.white)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color.black.opacity(0.6))
                .cornerRadius(20)
            }
            
            
            Spacer()
        }
        .padding(.vertical, 40)
        .padding(.horizontal,10)
    }
    
    @ViewBuilder
    fileprivate func createHeaderBackGroundPoster() -> some View {
        
        if let posterURL = viewModel.personDetails?.getPosterURL(with: .w500) {
            KFImage(posterURL)
                .placeholder {
                    Rectangle()
                        .foregroundColor(.gray.opacity(0.3))
                        .overlay {
                            Image(systemName: "photo")
                                .foregroundColor(.gray)
                        }
                }
                .resizable()
        } else {
            Rectangle()
                .foregroundColor(.gray.opacity(0.3))
                .overlay {
                    Image(systemName: "photo")
                        .foregroundColor(.gray)
                }
        }
        
    }
    
    fileprivate func createHeaderContent() -> some View {
        return VStack(alignment: .leading) {
            
            HStack {
                
                Button(action: {
                    dismiss()
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "chevron.left")
                            .font(.largeTitle)
                            .fontWeight(.medium)
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color.black.opacity(0.6))
                    .cornerRadius(20)
                }
                
                
                Spacer()
            }
            .padding(.vertical, 40)
            
            Spacer()
            
            VStack(alignment: .leading, spacing: 15) {
                Text(viewModel.personDetails?.name ??  "No Title Available")
                    .font(.title)
                    .bold()
                
                if let birthday = viewModel.personDetails?.birthday, !birthday.isEmpty {
                    HStack {
                        Image(systemName: "calendar")
                            .foregroundColor(.gray)
                        Text(birthday)
                            .font(.title2)
                    }
                }
                
                if let placeOfBirth = viewModel.personDetails?.placeOfBirth, !placeOfBirth.isEmpty {
                    HStack {
                        Image(systemName: "mappin.and.ellipse")
                            .foregroundColor(.gray)
                        Text(placeOfBirth)
                            .font(.title2)
                    }
                }
                
                
                
            }
            .foregroundStyle(.white)
            .padding(.bottom, 60)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .frame(maxHeight: .infinity)
        .padding()
        .background(LinearGradient(colors: [.black.opacity(0.3), .black.opacity(0.7)], startPoint: .top, endPoint: .bottom))
    }
    
    
    fileprivate func getPersonBiography() -> some View {
        
        return VStack(alignment: .leading,spacing: 5) {
            
            Text("Biography")
                .font(.title)
                .bold()
                .padding(.leading)
            
            Text(viewModel.personDetails?.biography ?? "")
                .font(.headline)
                .padding()
            
                .frame(alignment: .center)
        }
        .foregroundStyle(.white)
        
    }
    
}


#Preview {
    PersonDetailsView(viewModel: PersonDetailsViewModel(personID: 20000), navigationPath: .constant(NavigationPath()))
}










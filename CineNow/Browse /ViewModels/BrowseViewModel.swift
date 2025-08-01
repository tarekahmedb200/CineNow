//
//  BrowseViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 29/07/2025.
//

import Foundation
import Combine

@MainActor
class BrowseViewModel: ObservableObject {
    
    enum SearchType :  String, CaseIterable {
        case movie = "Movies"
        case person = "Celebrities"
        case tvShow = "Tv Shows"
    }
    
    @Published var selectedSearchType: SearchType? = nil
    
    @Published var popularMovies: [MovieItem] = []
    @Published var searchedMovies: [MovieItem] = []
    @Published var searchedPeople: [PersonItem] = []
    @Published var searchedTVShows: [TVShowItem] = []
    
    @Published var moviePage: Int = 1
    @Published var tvShowPage: Int = 1
    @Published var personPage: Int = 1
    
    @Published var searchText: String = ""
    
    private var currentSearch: String = ""
    private var cancellables: Set<AnyCancellable> = []
    
    private var browseRepository : BrowseRepository
    
    
    init() {
        browseRepository = BrowseRepository()
        
        observeSearchText()
        observeSelectedType()
    }
    
    private func observeSearchText() {
        $searchText
            .throttle(for: 0.5, scheduler: DispatchQueue.main, latest: true)
            .sink(receiveValue: { [weak self] searchText in
                guard let weakSelf = self else { return }
                
                guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
                    weakSelf.selectedSearchType = nil
                    return
                }
                
                guard let selectedSearchType = weakSelf.selectedSearchType else {
                    weakSelf.selectedSearchType = .movie
                    return
                }
                
                switch selectedSearchType {
                case .movie:
                    Task {
                        await weakSelf.getSearchedMovies()
                    }
                case .person:
                    Task {
                        await weakSelf.getSearchedPersons()
                    }
                case .tvShow:
                    Task {
                        await weakSelf.getSearchedTVShows()
                    }
                }
                
            })
            .store(in: &cancellables)
    }
    
    private func observeSelectedType() {
        $selectedSearchType
            .sink(receiveValue: { [weak self] selectedType in
                guard let weakSelf = self else { return }
                
                switch selectedType {
                    
                case .movie:
                    Task {
                        await weakSelf.getSearchedMovies()
                    }
                case .person:
                    Task {
                        await weakSelf.getSearchedPersons()
                    }
                case .tvShow:
                    Task {
                        await weakSelf.getSearchedTVShows()
                    }
                    
                case .none:
                    Task {
                        await weakSelf.getPopularMovies()
                    }
                }
            })
            .store(in: &cancellables)
    }
    
    func loadMoreMovies() async {
        moviePage += 1
        await getSearchedMovies()
    }
    
    
    func loadMoreTVShows() async {
        tvShowPage += 1
        await getSearchedTVShows()
    }
    
    func loadMoreSearchedPersons() async {
        personPage += 1
        await getSearchedMovies()
    }
    
    
    private func getPopularMovies() async {
        do {
            popularMovies = try await browseRepository.getPopularMovies()
        } catch  {
            print(error)
        }
    }
    
    private func getSearchedMovies() async {
        do {
            
            if currentSearch != searchText {
                moviePage = 1
                searchedMovies.removeAll()
            }
            
            currentSearch = searchText
            
            let fetchedSearchedMovies = try await browseRepository.searchMovies(query: currentSearch, page: moviePage)
            searchedMovies.append(contentsOf: fetchedSearchedMovies)
        } catch  {
            print(error)
        }
    }
    
    private func getSearchedTVShows() async {
        do {
            
            if currentSearch != searchText {
                tvShowPage = 1
                searchedTVShows.removeAll()
            }
            
            currentSearch = searchText
            
            let fetchedSearchedTVShows = try await browseRepository.searchTVShow(query: currentSearch, page: tvShowPage)
            searchedTVShows.append(contentsOf: fetchedSearchedTVShows)
        } catch  {
            print(error)
        }
    }
    
    private func getSearchedPersons() async {
        do {
            
            if currentSearch != searchText {
                personPage = 1
                searchedPeople.removeAll()
            }
            
            currentSearch = searchText
            
            let fetchedSearchPersons = try await browseRepository.searchPersons(query: currentSearch, page: personPage)
            searchedPeople.append(contentsOf: fetchedSearchPersons)
        } catch  {
            print(error)
        }
    }
}

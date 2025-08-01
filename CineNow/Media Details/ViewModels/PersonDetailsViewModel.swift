//
//  PersonDetailsViewModel.swift
//  CineNow
//
//  Created by tarek ahmed on 30/07/2025.
//

import Foundation


@MainActor
class PersonDetailsViewModel: ObservableObject {
    
    @Published var personDetails: PersonDetails?
    @Published var personMovies : [MovieItem] = []
    @Published var personTVShows : [TVShowItem] = []
    
    @Published var isloading : Bool = false
    @Published var showAlert : Bool = false
    @Published var errorMessage : String = "" {
        didSet {
            if !errorMessage.isEmpty {
                self.showAlert = true
            }
        }
    }
    
    private var personDetailsRepository: PersonDetailsRepository
    private var personID: Int
    
    init(personID: Int) {
        personDetailsRepository = PersonDetailsRepository()
        self.personID = personID
        
        Task {
            
            await withTaskGroup(of: Void.self) { group in
                group.addTask { [weak self] in
                    await self?.getPersonDetails()
                }
                
                group.addTask { [weak self] in
                    await self?.getPersonMovies()
                }
                
                group.addTask { [weak self] in
                    await self?.getPersonTVShows()
                }
                
            }
            
        }
    }
    
    func getPersonDetails() async {
        do {
            personDetails = try await personDetailsRepository.getPersonDetails(personID: personID)
            
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getPersonMovies() async {
        do {
            personMovies = try await personDetailsRepository.getPersonMovies(personID: personID)
            
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    func getPersonTVShows() async {
        do {
            personTVShows = try await personDetailsRepository.getPersonTVShows(personID: personID)
        } catch  {
            errorMessage = error.localizedDescription
        }
    }
    
    
    
}

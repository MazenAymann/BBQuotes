//
//  ViewModel.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 02/08/2025.
//

import Foundation

@Observable
@MainActor
class ViewModel {
    
    enum FetchStatus {
        case notStarted
        case fetching
        case successQuote
        case successEpisode
        case failed(error: Error)
    }
    
    private(set) var status: FetchStatus = .notStarted
    
    private let fetcher = FetchService()
    
    var quote: Quote?
    var character: Char?
    var episode: Episode?
    
    func getQuote(for show: String) async {
        status = .fetching
        
        do {
            quote = try await fetcher.fetchQuote(from: show)
                        
            character = try await fetcher.fetchCharacter(quote?.character ?? "")
                        
            if let name = character?.name {
                character?.death = try await fetcher.fetchDeath(for: name)
            }
            
            status = .successQuote
        } catch {
            print("error fetching data: \(error)")
            status = .failed(error: error)
        }
    }
    
    func getEpisode(for show: String) async {
        status = .fetching
        
        do {
            episode = try await fetcher.fetchEpisode(from: show)
            
            status = .successEpisode
        } catch {
            print("error fetching data: \(error)")
            status = .failed(error: error)
        }
    }
}

//
//  FetchService.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 01/08/2025.
//

import Foundation

struct FetchService{
    
    private enum FetchErrors: Error{
        case badResponse
        case decodingError
    }
    
    private let baseURL = URL(string: "https://breaking-bad-api-six.vercel.app/api")!
    
    func fetchQuote(from show: String) async throws -> Quote {
        
        let fetchURL = baseURL
            .appending(path: "quotes/random")
            .appending(queryItems: [URLQueryItem(name: "production", value: show)])
        
        let (data, response) = try await URLSession.shared.data(from: fetchURL)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw FetchErrors.badResponse
        }
        
        do {
            return try JSONDecoder().decode(Quote.self, from: data)
        } catch {
            throw FetchErrors.decodingError
        }
        
    }
    
    func fetchCharacter(_ character: String) async throws -> Char {
        
        let fetchURL = baseURL
            .appending(path: "characters")
            .appending(queryItems: [URLQueryItem(name: "name", value: character)])
                
        let (data, response) = try await URLSession.shared.data(from: fetchURL)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw FetchErrors.badResponse
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        do {
            let characters = try decoder.decode([Char].self, from: data)
            return characters[0]
            
        } catch {
            throw FetchErrors.decodingError
        }
        
    }
    
    func fetchDeath(for character: String) async throws -> Death? {
        let fetchURL = baseURL.appending(path: "deaths")
                
        let (data, response) = try await URLSession.shared.data(from: fetchURL)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw FetchErrors.badResponse
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        do {
            let deaths = try decoder.decode([Death].self, from: data)
            
            for death in deaths {
                if death.character == character {
                    return death
                }
            }
            
            return nil
            
        } catch {
            throw FetchErrors.decodingError
        }
        
    }
    
    func fetchEpisode(from show: String) async throws -> Episode? {
        
        let fetchURL = baseURL
            .appending(path: "episodes")
            .appending(queryItems: [URLQueryItem(name: "production", value: show)])
        
        let (data, response) = try await URLSession.shared.data(from: fetchURL)
        
        guard let response = response as? HTTPURLResponse, response.statusCode == 200 else {
            throw FetchErrors.badResponse
        }
        
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        
        do {
            let episodes = try decoder.decode([Episode].self, from: data)
            return episodes.randomElement()
            
        } catch {
            throw FetchErrors.decodingError
        }
        
    }
}

//
//  Episode.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 03/08/2025.
//

import Foundation

struct Episode: Decodable {
    let episode: Int
    let title, synopsis, writtenBy, directedBy, airDate: String
    let image: URL
    
    var seasonEpisode: String{
        return "Season \(episode / 100), Episode \(episode % 100)"
    }
}

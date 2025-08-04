//
//  EpisodeView.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 03/08/2025.
//

import SwiftUI

struct EpisodeView: View {
    let episode: Episode?
    var body: some View {
        VStack(alignment: .leading){
            Text(episode?.title ?? "")
                .font(.title)
                .bold()
            
            Text(episode?.seasonEpisode ?? "")
                .font(.title2)
            
            AsyncImage(url: episode?.image) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(7)
            } placeholder: {
                ProgressView()
            }
            
            Text(episode?.synopsis ?? "")
                .font(.callout)
                .padding(.bottom, 10)
            
            Text("Written by: \(episode?.writtenBy ?? "")")
                .font(.caption)
            
            Text("Directed by: \(episode?.directedBy ?? "")")
                .font(.caption)
            
            Text("Aired: \(episode?.airDate ?? "")")
                .font(.caption)
            
            
        }
        .padding()
        .background(.ultraThinMaterial)
        .cornerRadius(7)
        .padding()
    }
}

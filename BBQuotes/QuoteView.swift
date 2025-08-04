//
//  QuoteView.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 04/08/2025.
//

import SwiftUI

struct QuoteView: View {
    let quote: Quote?
    let character: Char?
    let geo: GeometryProxy
    @Binding var isCharInfoOpened: Bool

    var body: some View {
        VStack{
            Text("\"\(quote?.quote ?? "")\"")
                .minimumScaleFactor(0.5)
                .foregroundStyle(.white)
                .padding()
                .background(.thinMaterial)
                .cornerRadius(7)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                .italic()
            
            ZStack(alignment: .bottom){
                TabView{
                    ForEach(character!.images, id: \.self){ imageURL in
                        AsyncImage(url: imageURL) { image in
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: geo.size.width / 1.1, height: geo.size.height / 1.8)
                        } placeholder: {
                            ProgressView()
                                .padding(.bottom, 120)
                        }
                    }
                }.tabViewStyle(.page)
                Text("\(character?.name ?? "")")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 5)
                    .background(.ultraThinMaterial)
                    .fontWeight(.bold)
                
                
            }
            .frame(width: geo.size.width / 1.1, height: geo.size.height / 1.8)
            .cornerRadius(7)
            .onTapGesture {
                isCharInfoOpened.toggle()
            }
        }
    }
}

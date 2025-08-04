//
//  FetchView.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 02/08/2025.
//

import SwiftUI

struct FetchView: View{
    var vm = ViewModel()
    let show: String
    @State var isCharInfoOpened: Bool = false
    
    var body: some View {
        GeometryReader{ geo in
            ZStack{
                Image(show.removeSpacesAndLowercase())
                    .resizable()
                    .frame(width: geo.size.width * 2.7, height: geo.size.height * 1.2)
                
                
                VStack{
                    VStack{
                        Spacer(minLength: 145)
                        
                        switch vm.status {
                        case .notStarted:
                            EmptyView()
                        case .fetching:
                            ProgressView()
                        case .successQuote:
                            QuoteView(
                                quote: vm.quote,
                                character: vm.character,
                                geo: geo,
                                isCharInfoOpened: $isCharInfoOpened
                            )
                            
                            
                        case .successEpisode:
                            EpisodeView(episode: vm.episode)
                                .frame(maxWidth: geo.size.width, alignment: .leading)
                            
                        case .failed(let error):
                            Text(error.localizedDescription)
                        }
                        
                        Spacer(minLength: 30)
                    }
                    
                    HStack{
                        Button{
                            Task{
                                await vm.getQuote(for: show)
                            }
                        } label: {
                            Text("Get Random Quote")
                                .font(.title3)
                                .foregroundStyle(.white)
                                .padding()
                                .padding(.horizontal)
                                .background(Color(show.removeSpaces().appending("Button")))
                                .cornerRadius(7)
                                .shadow(color: .black, radius: 8)
                        }
                        
                        Spacer()
                        
                        Button{
                            Task{
                                await vm.getEpisode(for: show)
                            }
                        } label: {
                            Text("Get Random Episode")
                                .font(.title3)
                                .foregroundStyle(.white)
                                .padding()
                                .padding(.horizontal)
                                .background(Color(show.removeSpaces().appending("Button")))
                                .cornerRadius(7)
                                .shadow(color: .black, radius: 8)
                        }
                    }
                    .padding(.horizontal, 10)
                    Spacer(minLength: 185)
                }
                .frame(width: geo.size.width)
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .ignoresSafeArea()
        .toolbarBackgroundVisibility(.visible, for: .tabBar)
        .sheet(isPresented: $isCharInfoOpened) {
            
            if let char = vm.character {
                CharacterView(character: char, show: show)
            }
            
        }.onAppear {
            Task{
                await vm.getQuote(for: show)
            }
        }
    }
}

#Preview {
    FetchView(show: "Breaking Bad")
}

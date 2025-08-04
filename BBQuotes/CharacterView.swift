//
//  CharacterView.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 03/08/2025.
//

import SwiftUI

struct CharacterView: View {
    let character: Char
    let show: String
    
    var body: some View {
        GeometryReader{ geo in
            ScrollViewReader{ proxy in
                ZStack(alignment: .top){
                    Image(show.removeSpacesAndLowercase())
                        .resizable()
                        .scaledToFit()
                    
                    ScrollView{
                        TabView{
                            ForEach(character.images, id: \.self){ imageURL in
                                
                                AsyncImage(url: imageURL) { image in
                                    image
                                        .resizable()
                                        .scaledToFill()
                                    
                                    
                                } placeholder: {
                                    ProgressView()
                                        .padding(.top, 50)
                                }
                            }
                        }
                        .tabViewStyle(.page)
                        .frame(width: geo.size.width / 1.2, height: geo.size.height / 1.7)
                        .clipShape(.rect(cornerRadius: 25))
                        .padding(.top, 60)
                        
                        VStack(alignment: .leading){
                            Text(character.name)
                                .fontWeight(.bold)
                                .font(.largeTitle)
                                .padding(.top, 20)
                            
                            Text("Portrayed by: \(character.portrayedBy)")
                            
                            Divider()
                            
                            Text("\(character.name)'s character information")
                            
                            Text("Born: \(character.birthday)")
                            
                            Divider()
                            
                            Text("Occupations:")
                            ForEach(character.occupations, id: \.self){ occupation in
                                Text("· \(occupation)")
                            }
                            
                            Divider()
                            
                            Text("Nicknames: ")
                            if character.aliases.count > 0 {
                                ForEach(character.aliases, id: \.self){ alias in
                                    Text("· \(alias)")
                                }
                            } else {
                                Text("None")
                            }
                            
                            Divider()
                            
                            DisclosureGroup("Status ⚠"){
                                VStack(alignment: .leading) {
                                    Text(character.status)
                                    
                                    if let death = character.death{
                                        AsyncImage(url: death.image) { image in
                                            image
                                                .resizable()
                                                .scaledToFill()
                                                .clipShape(.rect(cornerRadius: 25))
                                                .onAppear{
                                                    withAnimation {
                                                        proxy.scrollTo(1, anchor: .bottom)
                                                    }
                                                }
                                        } placeholder: {
                                            ZStack {
                                                Color.clear
                                                    .frame(width: geo.size.width / 1.2, height: geo.size.height / 1.7)
                                                ProgressView()
                                            }
                                        }
                                        
                                        Text("How: \(death.details)")
                                        
                                        Text("Last words: \(death.lastWords)")
                                    }
                                }
                                .padding(.top, 10)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .id(1)
                            }
                            .tint(.primary)
                        }
                        .frame(width: geo.size.width/1.25, alignment: .leading)
                    }
                    .scrollIndicators(.hidden)
                }
            }
            .padding(.bottom,40)
            .ignoresSafeArea()
        }
    }
}

#Preview {
    let char = Char(name: "Walter White", birthday: "09-07-1958", portrayedBy: "Bryan Cranston", status: "Dead", occupations: ["Co-Founder of Gray Matter Technologies","Chemistry Teacher at J. P. Wynne High School","Car Wash Attendant at A1A Car Wash","Crystal Meth Manufacturer","Meth Kingpin","Owner of A1A Car Wash"], aliases: ["Walt","Heisenberg","Mr. White","Mr. W","Walt Jackson","Mr. Mayhew"], images: [URL(string: "https://images.amcnetworks.com/amc.com/wp-content/uploads/2015/04/cast_bb_700x1000_walter-white-lg.jpg")!], death: nil)
    
    CharacterView(character: char, show: "Breaking Bad")
}

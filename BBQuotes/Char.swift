//
//  Char.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 01/08/2025.
//

import Foundation

struct Char: Decodable{
    let name, birthday, portrayedBy, status: String
    let occupations, aliases: [String]
    let images: [URL]
    var death: Death? = nil
}

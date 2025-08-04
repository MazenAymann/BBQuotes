//
//  StringExt.swift
//  BBQuotes
//
//  Created by Mazen Ayman on 03/08/2025.
//

extension String{
    func removeSpaces() -> String{
        self.replacingOccurrences(of: " ", with: "")
    }
    
    func removeSpacesAndLowercase() -> String{
        self.removeSpaces().lowercased()
    }
}

//
//  PopularLocation.swift
//  PropertyFinder
//
//  Created by Toqsoft on 24/11/26.
//

import Foundation

struct PopularLocation : Codable {
    let cityName: String
    let propertyCount: Int
    let imageName: String
}


struct City: Codable {
    let name: String
}

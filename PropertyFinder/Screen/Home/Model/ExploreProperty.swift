//
//  ExploreProperty.swift
//  PropertyFinder
//
//  Created by Toqsoft on 30/11/26.
//

import Foundation

struct ExploreProperty: Codable {
    let id: String
    let imageName: String
    let isFeatured: Bool
    let photoCount: Int
    
    let category: String
    let referenceId: String
    let title: String
    let location: String
    
    let pricing: PropertyPricing
    let specs: PropertySpecs
    let features: [String]
}

struct PropertyPricing: Codable {
    let id: String
    let price: Int
    let displayPrice: String
    let originalPrice: Int?
    let paymentTerms: String
}

struct PropertySpecs: Codable {
    let beds: Int
    let baths: Int
    let area: String
    let level: String
}

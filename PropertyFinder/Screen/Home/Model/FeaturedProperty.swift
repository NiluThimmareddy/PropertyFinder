//
//  FeaturedProperty.swift
//  PropertyFinder
//
//  Created by Toqsoft on 25/11/26.
//

import Foundation

struct FeaturedProperty: Identifiable, Codable {
    let id = UUID()
    let referenceId: String       // e.g., "ID: 8420-DAM"
    let title: String             // e.g., "3 Bedroom Modern Apartment"
    let price: String                // e.g., 1450000 (Better to keep as Int for sorting/formatting)
    let location: String          // e.g., "Damascus, Abu Roumman"
    let imageName: String         // Name of the image asset in your project
    let isFeatured: Bool       // Determines if the green "Featured" badge shows
    let imageCount: String           // e.g., 24 (for the "1/24" badge)
    let isFavorite: Bool          // State for the heart icon
    
    // Specifications
    let beds: Int
    let baths: Int
    let areaSqFt: Int
}

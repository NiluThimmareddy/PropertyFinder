//
//  PropertyLocationDetail.swift
//  PropertyFinder
//
//  Created by Toqsoft on 26/11/26.
//

import Foundation

struct LocationDetail: Codable {
    let imageName: String       // e.g., "ic_damascus_city"
    let badgeTitle: String      // e.g., "CAPITAL HUB"
    let propertyCount: Int      // e.g., 1240
    let cityName: String        // e.g., "Damascus"
    let description: String     // The paragraph text
    let tags: [PropertyName]          // e.g., ["Apartments", "Villas", "Houses"]
}


struct PropertyName : Codable {
    let tags: String
}

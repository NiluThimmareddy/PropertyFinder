//
//  CompareProperty.swift
//  PropertyFinder
//
//  Created by Toqsoft on 14/12/26.
//

import Foundation

struct CompareProperty: Codable {
    let imageName: String
    let badgeType: String       // e.g., "Rent" or "Sale"
    let referenceId: String     // e.g., "REF-DAM-1042"
    let title: String           // e.g., "Modern Apartment"
    let location: String        // e.g., "Abu Roumman, Damascus"
    
    let priceValue: String      // e.g., "1,450k" or "12.8M"
    let priceCurrency: String   // e.g., "SYP"
    let priceSuffix: String?    // e.g., "/mo" (Optional, only for Rent)
}

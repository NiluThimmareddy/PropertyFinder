//
//  SavedSearchModel.swift
//  PropertyFinder
//
//  Created by ToqSoft on 24/12/26.
//

import Foundation

struct SavedSearchModel : Codable{
    
    let title : String
    let type : String
    let locationIcon : String
    let location : String
    let image : String
    let price : String
    let bedroom : Int
    let bathroom : Int
    let area : String
    let areaIcon : String
    let newListing : Int
    let priceDrop : Int
    let updatedTime : String
    let isSwitchOn : Bool
    
}

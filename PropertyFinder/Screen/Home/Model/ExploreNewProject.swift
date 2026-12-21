//
//  ExploreNewProject.swift
//  PropertyFinder
//
//  Created by Toqsoft on 25/11/26.
//

import Foundation

struct ExploreNewProject: Codable {
    let id: String
    let imageName: String
    let deliveryDate: String
    let developerName: String
    let projectName: String
    let location: String         
}

import Foundation

struct ExploreProject: Codable {
    let id: String
    let imageName: String
    let statusBadge: String?
    let photoCount: Int
    let developerName: String
    let projectName: String
    let location: String
    let startingPrice: String
    let priceNote: String
    let unitTypes: String
    let deliveryDate: String
    let paymentPlan: String
    var isInCompare: Bool
}

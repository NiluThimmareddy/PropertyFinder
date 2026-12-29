//
//  FavouriteItem.swift
//  PropertyFinder
//
//  Created by Toqsoft on 10/12/26.
//

import Foundation

enum FavouriteItems: Codable {

    case exploreProject(ExploreProject)
    case exploreProperty(ExploreProperty)

    private enum CodingKeys: String, CodingKey {
        case type
        case project
        case property
    }

    private enum ItemType: String, Codable {
        case project
        case property
    }

    func encode(to encoder: Encoder) throws {

        var container = encoder.container(keyedBy: CodingKeys.self)

        switch self {

        case .exploreProject(let project):
            try container.encode(ItemType.project, forKey: .type)
            try container.encode(project, forKey: .project)

        case .exploreProperty(let property):
            try container.encode(ItemType.property, forKey: .type)
            try container.encode(property, forKey: .property)
        }
    }

    init(from decoder: Decoder) throws {

        let container = try decoder.container(keyedBy: CodingKeys.self)

        let type = try container.decode(ItemType.self, forKey: .type)

        switch type {

        case .project:
            let project = try container.decode(
                ExploreProject.self,
                forKey: .project
            )
            self = .exploreProject(project)

        case .property:
            let property = try container.decode(
                ExploreProperty.self,
                forKey: .property
            )
            self = .exploreProperty(property)
        }
    }
}


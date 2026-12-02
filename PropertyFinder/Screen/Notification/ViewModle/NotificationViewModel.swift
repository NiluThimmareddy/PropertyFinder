//
//  NotificationViewModel.swift
//  PropertyFinder
//
//  Created by Toqsoft on 30/11/26.
//

struct NotificationModel : Decodable{
    let title : String
    let description : String
    let image : String
    let date : String
    
    enum CodingKeys: CodingKey {
        case title
        case description
        case image
        case date
    }
    
    init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.title = try container.decodeIfPresent(String.self, forKey: .title) ?? ""
        self.description = try container.decodeIfPresent(String.self, forKey: .description) ?? ""
        self.image = try container.decodeIfPresent(String.self, forKey: .image) ?? ""
        self.date = try container.decodeIfPresent(String.self, forKey: .date) ?? ""
    }
    
   
    
    
}

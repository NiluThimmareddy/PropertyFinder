//
//  FavouritesVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 04/12/26.
//

import UIKit
enum FavouriteItem : Codable{
    case ExploreProject(ExploreProject)
    case ExploreProperty(ExploreProperty)
    case featuredProperty(FeaturedProperty)
    
    var id: String {

            switch self {

            case .ExploreProject(let project):
                return "project_\(project.id)"

            case .ExploreProperty(let property):
                return "property_\(property.id)"
            case .featuredProperty(let fproperty):
                return "Featured property_\(fproperty.referenceId)"
            }
        }
}
class FavouritesVC: UIViewController {

    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var favouriteLabel: UILabel!
    @IBOutlet weak var sortButton: UIButton!
    @IBOutlet weak var savedPropertiesLabel: UILabel!
    @IBOutlet weak var saveSearchAlertView: UIView!
    @IBOutlet weak var activeSearchInstantLabel: UILabel!
    @IBOutlet weak var viewButton: UIButton!
    @IBOutlet weak var filterButton: UIButton!
    @IBOutlet weak var favouritesTableView: UITableView!
    @IBOutlet weak var favouritesTableViewHeightConstraint: NSLayoutConstraint!
    
    //ExploreProject,ExploreProperty
    var FavouriteList : [FavouriteItem] {
        FavouritesManager.shared.favouriteItems
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(true)
        favouritesTableView.reloadData()
    }
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        FavouriteList.append(.ExploreProject(ExploreProject(imageName: "ic_explore1",statusBadge: "Available",photoCount: 18,developerName: "MODERN LIVING DEVELOPERS",projectName: "Skyline Horizon Residences",location: "Al Maza, Damascus",
//                                             startingPrice: "$310,000",priceNote: "cash or finance",unitTypes: "2 Bed | 3 Bed | 4 Bed",
//                                             deliveryDate: "Q3 2026",paymentPlan: "Flexible Payment Plan",isInCompare: false)))
//        
//        FavouriteList.append(.ExploreProperty(
//            ExploreProperty(imageName: "ic_property2",isFeatured: true,photoCount: 12,category: "MODERN DUPLEX",
//                referenceId: "ID: #MD-7712",title: "Spacious Family Duplex in Al-Malki",location: "Al Malki, Damascus",
//                pricing: PropertyPricing(
//                    price: 490000000,
//                    displayPrice: "490,000,000",
//                    originalPrice: 490000,
//                    paymentTerms: "$67,500 USD • Ready to Immediate Transfer"
//                ),
//                specs: PropertySpecs(
//                    beds: 4,
//                    baths: 3,
//                    area: "320 m²",
//                    level: "Double"
//                ),
//                features: [
//                    "Balcony",
//                    "Central A/C",
//                    "Zainthalter",
//                    "Walk-in Closet",
//                    "Landscaped Terrace"
//                ]
//            )))
//        
//        FavouriteList.append(.ExploreProject(ExploreProject(imageName: "ic_explore3",statusBadge: "Under Construction",photoCount: 18,developerName: "MODERN LIVING DEVELOPERS",projectName: "Skyline Horizon Residences",location: "Al Maza, Damascus",startingPrice: "$310,000",priceNote: "cash or finance",unitTypes: "2 Bed | 3 Bed | 4 Bed",deliveryDate: "Q3 2026",paymentPlan: "Flexible Payment Plan",isInCompare: false)))                
        setupUI()
    }

    @IBAction func viewButtonAction(_ sender: Any) {
    }
    
    @IBAction func filterButtonAction(_ sender: Any) {
    }
 
}

extension FavouritesVC : UITableViewDelegate, UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return FavouriteList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let index = indexPath.row
        switch FavouriteList[index]{
            
        case .ExploreProject(let project):
            
           
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: "ExploreNewProjectTVC",
                for: indexPath
            ) as? ExploreNewProjectTVC else {
                print("Failed to dequeue ExploreNewProjectTVC")
                return UITableViewCell()
            }
            
            cell.onFavouriteTapped = {
                guard let indexPath = self.favouritesTableView.indexPath(for: cell) else { return }
                if !FavouritesManager.shared.isFavourite(FavouriteItem.ExploreProject(project)) {
                    self.favouritesTableView.performBatchUpdates {
                        self.favouritesTableView.deleteRows(at: [indexPath], with: .automatic)
                        self.updateTableViewHeight()
                    } completion: { _ in
                        self.favouritesTableView.reloadData()
                        self.updateTableViewHeight()
                    }
     
                }
            }
            
            cell.configure(_with: project)
            return cell
            
        case .ExploreProperty(let property):
            
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: "ExplorePropertyListTVC",
                for: indexPath
            ) as? ExplorePropertyListTVC else {
                print("Failed to dequeue ExplorePropertyListTVC")
                return UITableViewCell()
            }
            cell.onFavouriteTapped = {
                
                    guard let indexPath = self.favouritesTableView.indexPath(for: cell) else { return }
    
                    
                if !FavouritesManager.shared.isFavourite(FavouriteItem.ExploreProperty(property)) {
                        self.favouritesTableView.performBatchUpdates {
                            self.favouritesTableView.deleteRows(at: [indexPath], with: .automatic)
                        } completion: { _ in
                            self.favouritesTableView.reloadData()
                        }
                }
            }
            cell.configure(_with: property, isInCompare: false)
            return cell
        case .featuredProperty(let fproject):
            guard let cell = tableView.dequeueReusableCell(
                withIdentifier: "FeaturedPropertiesTVC",
                for: indexPath
            ) as? FeaturedPropertiesTVC else {
                print("Failed to dequeue FeaturedPropertiesTVC")
                return UITableViewCell()
            }
            
            cell.onFavouriteTapped = {
                guard let indexPath = self.favouritesTableView.indexPath(for: cell) else { return }
                if !FavouritesManager.shared.isFavourite(FavouriteItem.featuredProperty(fproject)) {
                    self.favouritesTableView.performBatchUpdates {
                        self.favouritesTableView.deleteRows(at: [indexPath], with: .automatic)
                    } completion: { _ in
                        self.favouritesTableView.reloadData()
                    }
     
                }
            }
            
            cell.configure(_with: fproject)
            return cell
        }
    }
}

extension FavouritesVC {
    func setupUI() {
        favouritesTableView.register(UINib(nibName: "ExplorePropertyListTVC", bundle: nil),
                                            forCellReuseIdentifier: "ExplorePropertyListTVC")
        favouritesTableView.register(UINib(nibName: "ExploreNewProjectTVC", bundle: nil),
                                            forCellReuseIdentifier: "ExploreNewProjectTVC")
        
        favouritesTableView.register(UINib(nibName: "FeaturedPropertiesTVC", bundle: nil),
                                            forCellReuseIdentifier: "FeaturedPropertiesTVC")
        
        
        favouritesTableView.isScrollEnabled = false
        favouritesTableView.rowHeight = UITableView.automaticDimension
        updateTableViewHeight()
    }
    
    private func updateTableViewHeight() {

        var totalHeight: CGFloat = 0

        for item in FavouriteList {

            switch item {

            case .ExploreProject:
                totalHeight += 589.25

            case .ExploreProperty:
                totalHeight += 587.75
            case .featuredProperty:
                totalHeight += 453.75
                
            }
        }

        favouritesTableViewHeightConstraint.constant = totalHeight

        view.layoutIfNeeded()
    }
}

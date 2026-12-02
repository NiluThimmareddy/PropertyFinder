//
//  HomeViewController.swift
//  PropertyFinder
//
//  Created by Toqsoft on 24/11/26.
//

import UIKit

class HomeViewController: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var logoImgView: UIImageView!
    @IBOutlet weak var realEstateTitleLabel: UILabel!
    @IBOutlet weak var selectPriceTypeButton: UIButton!
    @IBOutlet weak var selectLanguageButton: UIButton!
    @IBOutlet weak var notificationButton: UIButton!
    @IBOutlet weak var searchView: UIView!
    @IBOutlet weak var searchStackView: UIStackView!
    @IBOutlet weak var searchStackViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var segmentView: UIView!
    @IBOutlet weak var segmentControl: UISegmentedControl!
    @IBOutlet weak var enterLocationView: UIView!
    @IBOutlet weak var enterYourLocationTF: UITextField!
    @IBOutlet weak var modernLivingView: UIView!
    @IBOutlet weak var modernLivingDevelopersButton: UIButton!
    @IBOutlet weak var searchProjectView: UIView!
    @IBOutlet weak var searchProjectKeywordsButton: UIButton!
    @IBOutlet weak var filterView: UIView!
    @IBOutlet weak var propertyTypeButton: UIButton!
    @IBOutlet weak var priceRangeButton: UIButton!
    @IBOutlet weak var bedRoomsButton: UIButton!
    @IBOutlet weak var filterButton: UIButton!
    @IBOutlet weak var searchpropertiesView: UIView!
    @IBOutlet weak var searchPropertiesButton: UIButton!
    @IBOutlet weak var popularLocationsLabel: UILabel!
    @IBOutlet weak var viewAllPopularLocationsButton: UIButton!
    @IBOutlet weak var discoverPopularLocationsLabel: UILabel!
    @IBOutlet weak var popularLocationsCollectionView: UICollectionView!
    @IBOutlet weak var featuredPropertiesLabel: UILabel!
    @IBOutlet weak var viewAllFeaturedPropertiesButton: UIButton!
    @IBOutlet weak var discoverFeaturedPropertiesLabel: UILabel!
    @IBOutlet weak var featuredPropertiesTableView: UITableView!
    @IBOutlet weak var exploreNewProjectLabel: UILabel!
    @IBOutlet weak var viewAllExploreNewProjectButton: UIButton!
    @IBOutlet weak var exploreNewHomesAndProjectsLabel: UILabel!
    @IBOutlet weak var exploreNewProjectCollectionView: UICollectionView!
    
    let popularLocations: [PopularLocation] = [
        PopularLocation(cityName: "Damascus",propertyCount: 1420,imageName: "ic_damascus"),
        PopularLocation(cityName: "Aleppo",propertyCount: 860,imageName: "ic_aleppo"),
        PopularLocation(cityName: "Latakia",propertyCount: 610,imageName: "ic_latakia"),
        PopularLocation(cityName: "Damascus",propertyCount: 1420,imageName: "ic_damascus"),
        PopularLocation(cityName: "Aleppo",propertyCount: 860,imageName: "ic_aleppo"),
        PopularLocation(cityName: "Latakia",propertyCount: 610,imageName: "ic_latakia")
    ]
    
    let featuredProperties: [FeaturedProperty] = [
        FeaturedProperty(referenceId: "8420-DAM",title: "3 Bedroom Modern Apartment",price: "1,450,000",location: "Damascus, Abu Roumman",imageName: "ic_property1",isFeatured: true,imageCount: "1/24",isFavorite: false,
            beds: 3,baths: 2,areaSqFt: 1850),
        FeaturedProperty(referenceId: "2950-YAF",title: "4 Bedroom Luxury Villa",price: "12,800,000",location: "Damascus, Malki",imageName: "ic_property2",isFeatured: true,imageCount: "1/24",isFavorite: false,beds: 4,
            baths: 4,areaSqFt: 3400)
    ]
    
    let exploreNewProjects: [ExploreNewProject] = [
        ExploreNewProject(imageName: "ic_explore1",deliveryDate: "Q3 2026 Delivery",developerName: "Levant Urban Developments",projectName: "Skyline Horizon Residences",location: "Kafarsouseh, Damascus"),
        ExploreNewProject(imageName: "ic_explore2",deliveryDate: "Under Construction",developerName: "Damascus Heritage Living",projectName: "The Old City Gardens",location: "Bab Sharqi Perimeter, Damascus"),
        ExploreNewProject(imageName: "ic_explore3",deliveryDate: "Ready to Move",developerName: "Syria Coastline Builders",projectName: "Latakia Blue Towers",location: "Corniche West, Latakia")
    ]
    
    private var normalSearchStackHeight: CGFloat = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTableView()
        setUpCollectionView()
        setUpUI()
    }
    
    @IBAction func notifictionButtonAction(_ sender: Any) {
    }
    
    @IBAction func filterButtonAction(_ sender: Any) {
    }
    
    @IBAction func searchPropertiesButtonAction(_ sender: Any) {
    }
    
    @IBAction func viewAllPopularLocationsButtonAction(_ sender: Any) {
        let storyboard = storyboard?.instantiateViewController(withIdentifier: "PopularLocationsVC") as! PopularLocationsVC
        storyboard.modalPresentationStyle = .fullScreen
        present(storyboard, animated: true)
//        self.navigationController?.pushViewController(storyboard, animated: true)
    }
    
    @IBAction func viewAllFeaturedPropertiesButtonAction(_ sender: Any) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "ExplorePropertyListVC") as! ExplorePropertyListVC
        vc.breadcrumbItems = ["Featured Properties"]
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }
    
    @IBAction func viewAllExploreNewProjectButtonAction(_ sender: Any) {
    }
 
    @IBAction func segmentControlValueChanged(_ sender: UISegmentedControl) {
        updateSearchViewForSegment()
    }
    
}

extension HomeViewController : UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == popularLocationsCollectionView {
            return popularLocations.count
        } else if collectionView == exploreNewProjectCollectionView {
            return exploreNewProjects.count
        } else {
            return 0
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == popularLocationsCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PopularLocationsCVC", for: indexPath) as! PopularLocationsCVC
            let locations = popularLocations[indexPath.row]
            cell.configure(_with: locations)
            return cell
        } else if collectionView == exploreNewProjectCollectionView {
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ExploreNewProjectCVC", for: indexPath) as! ExploreNewProjectCVC
            let newProject = exploreNewProjects[indexPath.row]
            cell.configure(_with: newProject)
            return cell
        } else {
            return UICollectionViewCell()
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == popularLocationsCollectionView {
            let itemWidth = collectionView.frame.width * 0.39
            let itemHeight =  collectionView.frame.height
            return CGSize(width: itemWidth, height: itemHeight)
        } else if collectionView == exploreNewProjectCollectionView {
            let itemWidth = collectionView.frame.width * 0.745
            let itemHeight =  collectionView.frame.height
            return CGSize(width: itemWidth, height: itemHeight)
        } else {
            return CGSize(width: 0, height: 0)
        }
        
    }
}

extension HomeViewController : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return min(2, featuredProperties.count)
    }
    
    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "FeaturedPropertiesTVC") as! FeaturedPropertiesTVC
        let featured = featuredProperties[indexPath.row]
        cell.configure(_with: featured)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 453.75
    }
}

extension HomeViewController {
    func setUpUI() {
        normalSearchStackHeight = searchStackViewHeightConstraint.constant
        updateSearchViewForSegment()
        segmentControl.setTitleTextAttributes([.foregroundColor: UIColor(hex: "#43474E")],for: .normal)
        segmentControl.setTitleTextAttributes([.foregroundColor: UIColor.white],for: .selected)
    }
    
    func setUpTableView() {
        featuredPropertiesTableView.delegate = self
        featuredPropertiesTableView.dataSource = self

        featuredPropertiesTableView.register(UINib(nibName: "FeaturedPropertiesTVC", bundle: Bundle.main),
            forCellReuseIdentifier: "FeaturedPropertiesTVC")
    }
    
    func setUpCollectionView() {
        popularLocationsCollectionView.register(UINib(nibName: "PopularLocationsCVC", bundle: nil), forCellWithReuseIdentifier: "PopularLocationsCVC")
        if let layouts = popularLocationsCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layouts.estimatedItemSize = .zero
        }
        
        exploreNewProjectCollectionView.register(UINib(nibName: "ExploreNewProjectCVC", bundle: nil), forCellWithReuseIdentifier: "ExploreNewProjectCVC")
        if let layout = exploreNewProjectCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = .zero
        }
    }
    
    func updateSearchViewForSegment() {

        let isNewProjects = segmentControl.selectedSegmentIndex == 2

        UIView.animate(withDuration: 0.25) {

            self.modernLivingView.isHidden = !isNewProjects
            self.searchProjectView.isHidden = !isNewProjects

            self.searchStackViewHeightConstraint.constant = isNewProjects
                ? self.normalSearchStackHeight
                : self.normalSearchStackHeight - 90

            self.view.layoutIfNeeded()
        }
    }
}

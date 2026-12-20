//
//  ExplorePropertyListVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 30/11/26.
//

import UIKit

enum ExplorePropertyListType {
    case featuredProperties
    case exploreNewProjects
}

class ExplorePropertyListVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var locationStackView: UIStackView!
    @IBOutlet weak var filterbutton: UIButton!
    @IBOutlet weak var explorePropertiesTableView: UITableView!
    @IBOutlet weak var explorePropertiesTableViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var centerView: UIView!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var viewMorePropertiesbutton: UIButton!
    @IBOutlet weak var showVerifiedPropertiesLabel: UILabel!
    @IBOutlet weak var browseMapViewButton: UIButton!
    @IBOutlet weak var breadcrumbScrollView: UIScrollView!
    @IBOutlet weak var propertiesSelectedLabel: UILabel!
    @IBOutlet weak var propertiesSelectedCountLabel: UILabel!
    @IBOutlet weak var clearAllButton: UIButton!
    @IBOutlet weak var propertyOneImgView: UIImageView!
    @IBOutlet weak var propertyTwoImgView: UIImageView!
    @IBOutlet weak var locationsLabel: UILabel!
    @IBOutlet weak var viewComparisonButton: UIButton!
    @IBOutlet weak var bottomViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var propertyOneImageBackView: UIView!
    @IBOutlet weak var propertyTwoImageBackView: UIView!
    
    
    var breadcrumbItems: [String] = []
    var listType: ExplorePropertyListType = .featuredProperties

    private let maxCompareCount = 3
    private var selectedCompareIndexes: Set<Int> = []
    
    let exploreProperties: [ExploreProperty] = [
        ExploreProperty(id: "1", imageName: "ic_explore3",isFeatured: true,photoCount: 18,category: "LUXURY PENTHOUSE",
            referenceId: "ID: #LP-9042",title: "Modern Luxury Penthouse in Abu Roummaneh",location: "Abu Roummaneh, Damascus",
                        pricing: PropertyPricing(id: "2", price: 850000000,displayPrice: "850,000,000",originalPrice: 850000,
                paymentTerms: "$65,400 USD • Ready to Immediate Transfer"
            ),
            specs: PropertySpecs(
                beds: 4,
                baths: 3,
                area: "280 m²",
                level: "6th Fl."
            ),
            features: [
                "Balcony",
                "Central A/C",
                "24/7 Generator",
                "Underground Parking",
                "Italian Marble"
            ]
        ),
        
        ExploreProperty(id: "3", imageName: "ic_popularLocation3",isFeatured: true,photoCount: 24,category: "LUXURY VILLA",
            referenceId: "ID: #LV-8829",title: "Coastal Garden Villa with Panoramic Sea View",location: "Al Rimal Al Shamali, Latakia",
            pricing: PropertyPricing(
                id: "1", price: 12000000, // Using the main figure, adjust to cents if needed
                displayPrice: "12,000,000",
                originalPrice: 120000,
                paymentTerms: "$15,270 USD • Ready to Immediate Transfer"
            ),
            specs: PropertySpecs(
                beds: 5,
                baths: 4,
                area: "450 m²",
                level: "3rd Fl."
            ),
            features: [
                "Private Garden",
                "Swimming Pool",
                "Sea View Terrace",
                "Smart Home System",
                "Solar Panels"
            ]
        ),
        
        ExploreProperty(id: "4", imageName: "ic_property2",isFeatured: true,photoCount: 12,category: "MODERN DUPLEX",
            referenceId: "ID: #MD-7712",title: "Spacious Family Duplex in Al-Malki",location: "Al Malki, Damascus",
            pricing: PropertyPricing(
                id: "2", price: 490000000,
                displayPrice: "490,000,000",
                originalPrice: 490000,
                paymentTerms: "$67,500 USD • Ready to Immediate Transfer"
            ),
            specs: PropertySpecs(
                beds: 4,
                baths: 3,
                area: "320 m²",
                level: "Double"
            ),
            features: [
                "Balcony",
                "Central A/C",
                "Zainthalter", 
                "Walk-in Closet",
                "Landscaped Terrace"
            ]
        )
    ]
    
    var exploreNewProjects: [ExploreProject] = [
        ExploreProject(id: "1", imageName: "ic_explore1",statusBadge: "Available",photoCount: 18,developerName: "MODERN LIVING DEVELOPERS",projectName: "Skyline Horizon Residences",location: "Al Maza, Damascus",
            startingPrice: "$310,000",priceNote: "cash or finance",unitTypes: "2 Bed | 3 Bed | 4 Bed",
            deliveryDate: "Q3 2026",paymentPlan: "Flexible Payment Plan",isInCompare: false),
        ExploreProject(id: "2", imageName: "ic_explore3",statusBadge: "Under Construction",photoCount: 18,developerName: "MODERN LIVING DEVELOPERS",projectName: "Skyline Horizon Residences",location: "Al Maza, Damascus",startingPrice: "$310,000",priceNote: "cash or finance",unitTypes: "2 Bed | 3 Bed | 4 Bed",deliveryDate: "Q3 2026",paymentPlan: "Flexible Payment Plan",isInCompare: false),
        ExploreProject(id: "", imageName: "ic_property2",statusBadge: "Off - Plan",photoCount: 18,developerName: "MODERN LIVING DEVELOPERS",projectName: "Skyline Horizon Residences",location: "Al Maza, Damascus",
            startingPrice: "$310,000",priceNote: "cash or finance",unitTypes: "2 Bed | 3 Bed | 4 Bed",
            deliveryDate: "Q3 2026",paymentPlan: "Flexible Payment Plan",isInCompare: false
        )
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func filterbuttonAction(_ sender: Any) {
    }
    
    @IBAction func viewMorePropertiesButtonAction(_ sender: Any) {
    }
    
    @IBAction func browseMapViewButtonAction(_ sender: Any) {
    }
    
    @IBAction func clearAllbuttonAction(_ sender: Any) {
        selectedCompareIndexes.removeAll()
        explorePropertiesTableView.reloadData()
        updateCompareView()
    }
    
    @IBAction func viewComparisonButtonAction(_ sender: Any) {
        let storyboard = storyboard?.instantiateViewController(withIdentifier: "ComparedPropertiesListVC") as! ComparedPropertiesListVC
        storyboard.modalPresentationStyle = .fullScreen
        present(storyboard, animated: true)
    }
    
}

extension ExplorePropertyListVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView,numberOfRowsInSection section: Int) -> Int {
        switch listType {
        case .featuredProperties:
            return exploreProperties.count
        case .exploreNewProjects:
            return exploreNewProjects.count
        }
    }
    
    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        switch listType {
        case .featuredProperties:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ExplorePropertyListTVC",for: indexPath
            ) as! ExplorePropertyListTVC
            let property = exploreProperties[indexPath.row]
            let isInCompare = selectedCompareIndexes.contains(indexPath.row)
            cell.configure(_with: property,isInCompare: isInCompare)
            cell.onCompareTapped = { [weak self] in
                guard let self = self else { return }
                self.toggleCompareSelection(at: indexPath.row)
            }
            return cell
        case .exploreNewProjects:
            let cell = tableView.dequeueReusableCell(withIdentifier: "ExploreNewProjectTVC",for: indexPath
            ) as! ExploreNewProjectTVC
            var explore = exploreNewProjects[indexPath.row]
            explore.isInCompare = selectedCompareIndexes.contains(indexPath.row)
            cell.configure(_with: explore)
            cell.onCompareTapped = { [weak self] in
                guard let self = self else { return }
                self.toggleCompareSelection(at: indexPath.row)
            }
            return cell
        }
    }
    
    func tableView(_ tableView: UITableView,heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch listType {
        case .featuredProperties:
            return 589.25
        case .exploreNewProjects:
            return 587.75
        }
    }
}

extension ExplorePropertyListVC {
    
    func setUpUI() {
        setupBreadcrumb()
        
        explorePropertiesTableView.delegate = self
        explorePropertiesTableView.dataSource = self
        explorePropertiesTableView.register(UINib(nibName: "ExplorePropertyListTVC", bundle: nil),
            forCellReuseIdentifier: "ExplorePropertyListTVC")
        explorePropertiesTableView.register(UINib(nibName: "ExploreNewProjectTVC", bundle: nil),
            forCellReuseIdentifier: "ExploreNewProjectTVC")
        explorePropertiesTableView.isScrollEnabled = false
        explorePropertiesTableView.rowHeight = UITableView.automaticDimension
        updateTableViewHeight()

        breadcrumbScrollView.showsHorizontalScrollIndicator = false
        breadcrumbScrollView.alwaysBounceHorizontal = false
        
        setupCompareView()
    }
    
    private func updateTableViewHeight() {
        let totalHeight: CGFloat
        switch listType {
        case .featuredProperties: totalHeight = CGFloat(exploreProperties.count) * 589.25
        case .exploreNewProjects: totalHeight = CGFloat(exploreNewProjects.count) * 587.75
        }
        explorePropertiesTableViewHeightConstraint.constant = totalHeight + 10
        view.layoutIfNeeded()
    }
    
    private func setupCompareView() {
        bottomView.isHidden = true
        bottomViewHeightConstraint.constant = 0
        propertyOneImageBackView.isHidden = true
        propertyTwoImageBackView.isHidden = true
        updateCompareView()
    }
    
    private func toggleCompareSelection(at index: Int) {
        if selectedCompareIndexes.contains(index) {
            selectedCompareIndexes.remove(index)
        } else {
            guard selectedCompareIndexes.count < maxCompareCount else {
                let alert = UIAlertController(
                    title: "Compare Limit",
                    message: "You can compare a maximum of 3 properties.",
                    preferredStyle: .alert
                )
                alert.addAction(UIAlertAction(title: "OK", style: .default))
                present(alert, animated: true)
                return
            }
            selectedCompareIndexes.insert(index)
        }
        explorePropertiesTableView.reloadRows(
            at: [IndexPath(row: index, section: 0)],
            with: .none
        )
        updateCompareView()
    }
    
    private func updateCompareView() {

        let selectedCount = selectedCompareIndexes.count

        // Show comparison view for either list type
        let shouldShow = selectedCount > 0

        bottomView.isHidden = !shouldShow
        bottomViewHeightConstraint.constant = shouldShow ? 112 : 0

        // Selected count
        propertiesSelectedLabel.text = "\(selectedCount) Properties Selected"
        propertiesSelectedCountLabel.text = "\(selectedCount)/\(maxCompareCount)"

        // Selected property images and locations
        var selectedImages: [String] = []
        var selectedLocations: [String] = []

        switch listType {

        case .featuredProperties:

            let selectedProperties = selectedCompareIndexes
                .sorted()
                .compactMap { index -> ExploreProperty? in
                    guard exploreProperties.indices.contains(index) else {
                        return nil
                    }
                    return exploreProperties[index]
                }

            selectedImages = selectedProperties.map { $0.imageName }
            selectedLocations = selectedProperties.map { $0.location }

        case .exploreNewProjects:

            let selectedProjects = selectedCompareIndexes
                .sorted()
                .compactMap { index -> ExploreProject? in
                    guard exploreNewProjects.indices.contains(index) else {
                        return nil
                    }
                    return exploreNewProjects[index]
                }

            selectedImages = selectedProjects.map { $0.imageName }
            selectedLocations = selectedProjects.map { $0.location }
        }

        // Display selected locations
        locationsLabel.text = selectedLocations.joined(separator: " | ")

        // First property image
        let hasFirstImage = selectedImages.indices.contains(0)

        propertyOneImageBackView.isHidden = !hasFirstImage
        propertyOneImgView.image = hasFirstImage
            ? UIImage(named: selectedImages[0])
            : nil

        // Second property image
        let hasSecondImage = selectedImages.indices.contains(1)

        propertyTwoImageBackView.isHidden = !hasSecondImage
        propertyTwoImgView.image = hasSecondImage
            ? UIImage(named: selectedImages[1])
            : nil

        view.layoutIfNeeded()
    }
    
    private func setupBreadcrumb() {
        locationStackView.axis = .horizontal
        locationStackView.alignment = .center
        locationStackView.distribution = .fill
        locationStackView.spacing = 6
        locationStackView.arrangedSubviews.forEach {
            locationStackView.removeArrangedSubview($0)
            $0.removeFromSuperview()
        }
        let normalColor = UIColor(hex: "#43474E")
        let lastItemColor = UIColor(hex: "#022448")
        for (index, item) in breadcrumbItems.enumerated() {
            let label = UILabel()
            label.text = item
            label.font = .systemFont(ofSize: 18, weight: .semibold)
            label.textColor = index == breadcrumbItems.count - 1 ? lastItemColor : normalColor
            label.numberOfLines = 1
            label.setContentCompressionResistancePriority(.required,for: .horizontal)
            locationStackView.addArrangedSubview(label)
            if index < breadcrumbItems.count - 1 {
                let arrowImageView = UIImageView(
                    image: UIImage(systemName: "chevron.right")
                )
                arrowImageView.tintColor = normalColor
                arrowImageView.contentMode = .scaleAspectFit
                arrowImageView.widthAnchor.constraint(equalToConstant: 8).isActive = true
                arrowImageView.heightAnchor.constraint(equalToConstant: 10).isActive = true
                locationStackView.addArrangedSubview(arrowImageView)
            }
        }
        DispatchQueue.main.async {
            self.breadcrumbScrollView.layoutIfNeeded()

            let maxOffset = max(
                0,
                self.breadcrumbScrollView.contentSize.width -
                self.breadcrumbScrollView.bounds.width
            )

            self.breadcrumbScrollView.setContentOffset(
                CGPoint(x: maxOffset, y: 0),
                animated: false
            )
        }
    }
}

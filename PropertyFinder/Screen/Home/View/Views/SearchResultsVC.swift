//
//  SearchResultsVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 14/12/26.
//

import UIKit

class SearchResultsVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var searchResultTitleLabel: UILabel!
    @IBOutlet weak var filterButton: UIButton!
    @IBOutlet weak var locationLabel: UILabel!
    @IBOutlet weak var searchPropertyListTableView: UITableView!
    @IBOutlet weak var searchPropertyListTableviewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var propertiesSaveView: UIView!
    @IBOutlet weak var searchedLocationLabel: UILabel!
    @IBOutlet weak var propertiesFoundedLabel: UILabel!
    @IBOutlet weak var propertiesShowingVerifiedList: UILabel!
    @IBOutlet weak var saveButton: UIButton!
    @IBOutlet weak var locationWithFilteredTypeLabel: UILabel!
    @IBOutlet weak var clearFilterTypeButton: UIButton!
    @IBOutlet weak var filtersCountButton: UIButton!
    @IBOutlet weak var sortButton: UIButton!
    @IBOutlet weak var browseView: UIView!
    @IBOutlet weak var viewMorePropertiesButton: UIButton!
    @IBOutlet weak var showingFirstTenPropertiesLabel: UILabel!
    @IBOutlet weak var browseMapViewButton: UIButton!
    @IBOutlet weak var selectedPropertiesLabel: UILabel!
    @IBOutlet weak var selectedPropertiesCountLabel: UILabel!
    @IBOutlet weak var clearAllButton: UIButton!
    @IBOutlet weak var propertyOneImageBackView: UIView!
    @IBOutlet weak var propertyTwoImageBackView: UIView!
    @IBOutlet weak var propertyOneImageView: UIImageView!
    @IBOutlet weak var propertyTwoImgView: UIImageView!
    @IBOutlet weak var propertyNameLabel: UILabel!
    @IBOutlet weak var propertiesLocationLabel: UILabel!
    @IBOutlet weak var viewComparisonButton: UIButton!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var bottomViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var filterCountButtonWidthConstraint: NSLayoutConstraint!
    
    var listType: ExplorePropertyListType = .featuredProperties
    
    private var isSaved: Bool = false
    
    private let maxCompareCount = 2
    private var selectedCompareIndexes: Set<Int> = []
    
    let exploreProperties: [ExploreProperty] = [
        ExploreProperty(id: "3", imageName: "ic_explore3",isFeatured: true,photoCount: 18,category: "LUXURY PENTHOUSE",
            referenceId: "ID: #LP-9042",title: "Modern Luxury Penthouse in Abu Roummaneh",location: "Abu Roummaneh, Damascus",
                        pricing: PropertyPricing(id: "3", price: 850000000,displayPrice: "850,000,000",originalPrice: 850000,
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
        
        ExploreProperty(id: "2", imageName: "ic_popularLocation3",isFeatured: true,photoCount: 24,category: "LUXURY VILLA",
            referenceId: "ID: #LV-8829",title: "Coastal Garden Villa with Panoramic Sea View",location: "Al Rimal Al Shamali, Latakia",
            pricing: PropertyPricing(
                id: "2", price: 12000000, // Using the main figure, adjust to cents if needed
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
        
        ExploreProperty(id: "", imageName: "ic_property2",isFeatured: true,photoCount: 12,category: "MODERN DUPLEX",
            referenceId: "ID: #MD-7712",title: "Spacious Family Duplex in Al-Malki",location: "Al Malki, Damascus",
            pricing: PropertyPricing(
                id: "3", price: 490000000,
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
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }
    
    @IBAction func backbuttonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func filterButtonAction(_ sender: Any) {
        
    }
    
    @IBAction func saveButtonAction(_ sender: Any) {
        isSaved.toggle()
        updateSaveButtonUI()
    }
    
    @IBAction func clearFilterTypeButtonAction(_ sender: Any) {
    }
    
    @IBAction func filtersCountButtonAction(_ sender: Any) {
    }
    
    @IBAction func viewMorePropertiesButtonAction(_ sender: Any) {
    }
    
    @IBAction func browseMapViewButtonAction(_ sender: Any) {
    }
    
    @IBAction func clearAllButtonAcion(_ sender: Any) {
        selectedCompareIndexes.removeAll()
        searchPropertyListTableView.reloadData()
        updateCompareView()
    }
    
    @IBAction func viewComparisionButtonAction(_ sender: Any) {
        let storyboard = storyboard?.instantiateViewController(withIdentifier: "ComparedPropertiesListVC") as! ComparedPropertiesListVC
        storyboard.modalPresentationStyle = .fullScreen
        present(storyboard, animated: true)
    }
    
}

extension SearchResultsVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView,numberOfRowsInSection section: Int) -> Int {
        switch listType {
        case .featuredProperties:
            return exploreProperties.count
        case .exploreNewProjects:
            break
        }
        return 0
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
            break
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView,heightForRowAt indexPath: IndexPath) -> CGFloat {
        switch listType {
        case .featuredProperties:
            return 589.25
        case .exploreNewProjects:
            break
        }
        return 0
    }
}

extension SearchResultsVC {
    
    func setUpUI() {
        searchPropertyListTableView.delegate = self
        searchPropertyListTableView.dataSource = self
        searchPropertyListTableView.register(UINib(nibName: "ExplorePropertyListTVC", bundle: nil),
            forCellReuseIdentifier: "ExplorePropertyListTVC")
        searchPropertyListTableView.register(UINib(nibName: "ExploreNewProjectTVC", bundle: nil),
            forCellReuseIdentifier: "ExploreNewProjectTVC")
        searchPropertyListTableView.isScrollEnabled = false
        searchPropertyListTableView.rowHeight = UITableView.automaticDimension
        updateTableViewHeight()
        
        setupCompareView()
        setupFilterButton()
        updateSaveButtonUI()
    }
    
    private func updateTableViewHeight() {
        let totalHeight: CGFloat
        switch listType {
        case .featuredProperties:
            totalHeight = CGFloat(exploreProperties.count) * 589.25
        case .exploreNewProjects:
            totalHeight = 0
        }
        searchPropertyListTableviewHeightConstraint.constant = totalHeight + 10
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
        searchPropertyListTableView.reloadRows(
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
        selectedPropertiesLabel.text = "\(selectedCount) Properties Selected"
        selectedPropertiesCountLabel.text = "\(selectedCount)/\(maxCompareCount)"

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
            break
        }

        // Display selected locations
        propertiesLocationLabel.text = selectedLocations.joined(separator: " | ")

        // First property image
        let hasFirstImage = selectedImages.indices.contains(0)

        propertyOneImageBackView.isHidden = !hasFirstImage
        propertyOneImageView.image = hasFirstImage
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
    
    private func updateSaveButtonUI() {
        let symbolName = isSaved ? "checkmark" : "bookmark"
        let titleText = isSaved ? "Saved" : "Save"
        
        // Small icon configuration
        let symbolConfig = UIImage.SymbolConfiguration(pointSize: 12, weight: .semibold)
        let image = UIImage(systemName: symbolName, withConfiguration: symbolConfig)
        
        var config = UIButton.Configuration.plain()
        config.image = image
        config.title = titleText
        config.imagePadding = 6
        config.baseForegroundColor = .white
        config.contentInsets = NSDirectionalEdgeInsets(top: 8, leading: 14, bottom: 8, trailing: 14)
        
        // Match the dark blue pill background from your screenshot
        config.background.backgroundColor = UIColor(red: 10/255, green: 50/255, blue: 80/255, alpha: 1)
        config.background.cornerRadius = 20 // half of height for pill shape
        
        // Font for title
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { incoming in
            var outgoing = incoming
            outgoing.font = .systemFont(ofSize: 13, weight: .semibold)
            return outgoing
        }
        
        saveButton.configuration = config
    }
    
    private func setupFilterButton() {
        filtersCountButton.backgroundColor = UIColor(
            red: 30/255,
            green: 57/255,
            blue: 92/255,
            alpha: 1
        )

        filtersCountButton.layer.cornerRadius = 28
        filtersCountButton.clipsToBounds = true

        filterCountButtonWidthConstraint.constant = 140

        filtersCountButton.setTitle("", for: .normal)
        filtersCountButton.setImage(nil, for: .normal)

        filtersCountButton.subviews.forEach { subview in
            subview.removeFromSuperview()
        }

        let filterImageView = UIImageView(
            image: UIImage(
                systemName: "line.3.horizontal.decrease",
                withConfiguration: UIImage.SymbolConfiguration(
                    pointSize: 14,
                    weight: .semibold
                )
            )
        )

        filterImageView.tintColor = .white
        filterImageView.contentMode = .scaleAspectFit

        let titleLabel = UILabel()
        titleLabel.text = "Filters"
        titleLabel.textColor = .white
        titleLabel.font = .systemFont(
            ofSize: 11,
            weight: .bold
        )

        let badgeLabel = UILabel()
        badgeLabel.text = "3"
        badgeLabel.textColor = .white
        badgeLabel.backgroundColor = UIColor(
            red: 22/255,
            green: 128/255,
            blue: 112/255,
            alpha: 1
        )

        badgeLabel.font = .systemFont(
            ofSize: 10,
            weight: .bold
        )

        badgeLabel.textAlignment = .center
        badgeLabel.layer.cornerRadius = 12
        badgeLabel.clipsToBounds = true

        let spacer = UIView()

        let stackView = UIStackView(
            arrangedSubviews: [
                filterImageView,
                titleLabel,
                spacer,
                badgeLabel
            ]
        )

        stackView.axis = .horizontal
        stackView.alignment = .center
        stackView.distribution = .fill
        stackView.spacing = 5
        stackView.translatesAutoresizingMaskIntoConstraints = false

        filtersCountButton.addSubview(stackView)

        filterImageView.translatesAutoresizingMaskIntoConstraints = false
        badgeLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([

            stackView.leadingAnchor.constraint(
                equalTo: filtersCountButton.leadingAnchor,
                constant: 24
            ),

            stackView.trailingAnchor.constraint(
                equalTo: filtersCountButton.trailingAnchor,
                constant: -24
            ),

            stackView.centerYAnchor.constraint(
                equalTo: filtersCountButton.centerYAnchor
            ),

            filterImageView.widthAnchor.constraint(equalToConstant: 16),
            filterImageView.heightAnchor.constraint(equalToConstant: 16),

            badgeLabel.widthAnchor.constraint(equalToConstant: 24),
            badgeLabel.heightAnchor.constraint(equalToConstant: 24)
        ])
    }

}


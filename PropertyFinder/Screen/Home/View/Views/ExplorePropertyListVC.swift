//
//  ExplorePropertyListVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 30/11/26.
//

import UIKit

class ExplorePropertyListVC: UIViewController {

    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var topView: UIView!
    @IBOutlet weak var backButton: UIButton!
    @IBOutlet weak var locationStackView: UIStackView!
    @IBOutlet weak var filterbutton: UIButton!
    @IBOutlet weak var explorePropertiesTableView: UITableView!
    @IBOutlet weak var explorePropertiesTableViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var bottomView: UIView!
    @IBOutlet weak var viewMorePropertiesbutton: UIButton!
    @IBOutlet weak var showVerifiedPropertiesLabel: UILabel!
    @IBOutlet weak var browseMapViewButton: UIButton!
    @IBOutlet weak var breadcrumbScrollView: UIScrollView!
    
    var breadcrumbItems: [String] = []
    
    let exploreProperties: [ExploreProperty] = [
        ExploreProperty(imageName: "ic_explore3",isFeatured: true,photoCount: 18,category: "LUXURY PENTHOUSE",
            referenceId: "ID: #LP-9042",title: "Modern Luxury Penthouse in Abu Roummaneh",location: "Abu Roummaneh, Damascus",
            pricing: PropertyPricing(price: 850000000,displayPrice: "850,000,000",originalPrice: 850000,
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
        
        // 2. Coastal Garden Villa (Middle)
        ExploreProperty(imageName: "ic_popularLocation3",isFeatured: true,photoCount: 24,category: "LUXURY VILLA",
            referenceId: "ID: #LV-8829",title: "Coastal Garden Villa with Panoramic Sea View",location: "Al Rimal Al Shamali, Latakia",
            pricing: PropertyPricing(
                price: 12000000, // Using the main figure, adjust to cents if needed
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
        
        // 3. Spacious Family Duplex (Bottom)
        ExploreProperty(imageName: "ic_property2",isFeatured: true,photoCount: 12,category: "MODERN DUPLEX",
            referenceId: "ID: #MD-7712",title: "Spacious Family Duplex in Al-Malki",location: "Al Malki, Damascus",
            pricing: PropertyPricing(
                price: 490000000,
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
        setupBreadcrumb()
        
        explorePropertiesTableView.register(UINib(nibName: "ExplorePropertyListTVC", bundle: nil), forCellReuseIdentifier: "ExplorePropertyListTVC")
        updateTableViewHeight()
        breadcrumbScrollView.showsHorizontalScrollIndicator = false
        breadcrumbScrollView.alwaysBounceHorizontal = false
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
            label.font = .systemFont(ofSize: 11, weight: .bold)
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
    
    @IBAction func backButtonAction(_ sender: Any) {
        self.dismiss(animated: true)
    }
    
    @IBAction func filterbuttonAction(_ sender: Any) {
    }
    
    @IBAction func viewMorePropertiesButtonAction(_ sender: Any) {
    }
    
    @IBAction func browseMapViewButtonAction(_ sender: Any) {
    }
    
}


extension ExplorePropertyListVC : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return exploreProperties.count
    }
    
    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExplorePropertyListTVC",for: indexPath
        ) as! ExplorePropertyListTVC
        let property = exploreProperties[indexPath.row]
        cell.configure(_with: property)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 584.25
    }
}


extension ExplorePropertyListVC {
    private func updateTableViewHeight() {
        let rowHeight: CGFloat = 584.25
        let totalHeight = CGFloat(exploreProperties.count) * rowHeight
        explorePropertiesTableViewHeightConstraint.constant = totalHeight + 10
        view.layoutIfNeeded()
    }
}

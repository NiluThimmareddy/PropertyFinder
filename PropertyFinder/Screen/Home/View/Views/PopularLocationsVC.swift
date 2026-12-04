//
//  PopularLocationsVC.swift
//  PropertyFinder
//
//  Created by Toqsoft on 26/11/26.
//

import UIKit

class PopularLocationsVC: UIViewController {
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var insideScrollView: UIView!
    @IBOutlet weak var logoImgView: UIImageView!
    @IBOutlet weak var projectTitleLabel: UILabel!
    @IBOutlet weak var selectPriceButton: UIButton!
    @IBOutlet weak var selectLanguageButton: UIButton!
    @IBOutlet weak var notificationButton: UIButton!
    @IBOutlet weak var enterYourLocationTF: UITextField!
    @IBOutlet weak var selectLocationButton: UIButton!
    @IBOutlet weak var availabilityAndStatusButton: UIButton!
    @IBOutlet weak var searchPropertyButton: UIButton!
    @IBOutlet weak var popularLocationsListCollection: UICollectionView!
    @IBOutlet weak var allLocationsLabel: UILabel!
    @IBOutlet weak var areasAvailableCountLabel: UILabel!
    @IBOutlet weak var mostPropertiesButton: UIButton!
    @IBOutlet weak var propertiesListTableView: UITableView!
    @IBOutlet weak var propertiesListTableViewHeightConstraint: NSLayoutConstraint!
    
    let syrianCities: [City] = [City(name: "Damascus"),City(name: "Aleppo"),City(name: "Homs"),City(name: "Latakia"),City(name: "Hama"),City(name: "Tartus"),City(name: "Idlib"),City(name: "Daraa"),City(name: "As-Suwayda"),City(name: "Al-Hasakah"),City(name: "Deir ez-Zor"),City(name: "Raqqa"),City(name: "Quneitra"),City(name: "Douma"),City(name: "Darayya"),City(name: "Manbij"),City(name: "Afrin"),City(name: "Tadmur (Palmyra)"),City(name: "Salamiyah"),City(name: "Jableh"),City(name: "Baniyas"),City(name: "Ma'arrat al-Numan"),City(name: "Qamishli"),City(name: "Abu Kamal")
    ]
    
    let allLocations: [LocationDetail] = [
        LocationDetail(imageName: "ic_popularLocation1",badgeTitle: "CAPITAL HUB",propertyCount: 1240,cityName: "Damascus",description: "Central Syrian capital and major residential market with thriving artisanal enclaves, corporate centers...",tags: [PropertyName(tags: "Apartments"),PropertyName(tags: "Villas"),PropertyName(tags: "Houses")]
        ),
        LocationDetail(imageName: "ic_popularLocation2",badgeTitle: "DIPLOMATIC ENCLAVE",propertyCount: 310,
            cityName: "Abu Kamal",description: "Premier residential boulevard with embassy row and prestigious luxury apartments, lofty streets, and...",
            tags: [
                PropertyName(tags: "Apartments"),
                PropertyName(tags: "Penthouses"),
                PropertyName(tags: "Offices")
            ]
        ),
        LocationDetail(imageName: "ic_popularLocation3",badgeTitle: "MODERN RESIDENTIAL",propertyCount: 490,
            cityName: "Deir ez-Zor",description: "Fast-growing district of new upscale developments, diplomatic compounds, modern townhouses, and...",
            tags: [
                PropertyName(tags: "Apartments"),
                PropertyName(tags: "Duplexes"),
                PropertyName(tags: "Commercial")
            ]
        ),
        LocationDetail(imageName: "ic_popularLocation4",badgeTitle: "HISTORIC METROPOLIS",propertyCount: 860,
            cityName: "Aleppo",description: "Syria's historic northern economic hub renowned for heritage stone architecture, dynamic commerce, and...",
            tags: [
                PropertyName(tags: "Apartments"),
                PropertyName(tags: "Houses"),
                PropertyName(tags: "Commercial")
            ]
        )
    ]
    
    var selectedIndex: Int = 0
    var filteredLocations: [LocationDetail] = []
    
    
    var selectedCurrency :  currencyType = .usd
    var selectedLanguage :  AppLanguage = .english
    
    override func viewDidLoad() {
        super.viewDidLoad()
        enableSwipeToGoBack()
        setupDropDownMenus()
        popularLocationsListCollection.register(UINib(nibName: "PopularLocationsListCVC", bundle: nil), forCellWithReuseIdentifier: "PopularLocationsListCVC")
        popularLocationsListCollection.allowsSelection = true
        if let layouts = popularLocationsListCollection.collectionViewLayout as? UICollectionViewFlowLayout {
            layouts.estimatedItemSize = .zero
        }
        
        propertiesListTableView.register(UINib(nibName: "PopularLocationListTVC", bundle: nil), forCellReuseIdentifier: "PopularLocationListTVC")
        filteredLocations = allLocations
        propertiesListTableView.reloadData()
        updateTableViewHeight()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        showSwipeBackHintIfNeeded()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        let expectedHeight = propertiesListTableView.contentSize.height
        if propertiesListTableViewHeightConstraint.constant != expectedHeight && expectedHeight > 0 {
            propertiesListTableViewHeightConstraint.constant = expectedHeight
        }
    }
    
    @IBAction func notificationsButtonAction(_ sender: Any) {
        
        let stroryboard = UIStoryboard(name: "Notification", bundle: nil)
        let vc = stroryboard.instantiateViewController(withIdentifier: "NotificationViewController") as! NotificationViewController
    
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true)
    }
    
    @IBAction func searchPropertyButtonAction(_ sender: Any) {
    }
    
    @IBAction func mostPropertiesButtonAction(_ sender: Any) {
    }
    
}

extension PopularLocationsVC:UICollectionViewDelegate,UICollectionViewDataSource,
                             UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return syrianCities.count + 1
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "PopularLocationsListCVC", for: indexPath) as! PopularLocationsListCVC
        var cellText = ""
        if indexPath.row == 0 {
            cellText = "ALL (\(syrianCities.count))"
        } else {
            cellText = syrianCities[indexPath.row - 1].name
        }
        let isSelected = (indexPath.row == selectedIndex)
        cell.configure(_with: cellText, isSelected: isSelected)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView,didSelectItemAt indexPath: IndexPath) {
        selectedIndex = indexPath.row
        collectionView.reloadData()
        if indexPath.row == 0 {
            filteredLocations = allLocations
            print("Selected: ALL Cities")
        } else {
            let selectedCity = syrianCities[indexPath.row - 1]
            filteredLocations = allLocations.filter {
                $0.cityName.caseInsensitiveCompare(selectedCity.name) == .orderedSame
            }
            print("Selected: \(selectedCity.name)")
        }
        propertiesListTableView.reloadData()
        updateTableViewHeight()
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cityName: String
        if indexPath.row == 0 {
            cityName = "ALL (\(syrianCities.count))"
        } else {
            cityName = syrianCities[indexPath.row - 1].name
        }
        let font = UIFont.systemFont(ofSize: 14, weight: .medium)
        let textSize = (cityName as NSString).size(withAttributes: [.font: font])
        let horizontalPadding: CGFloat = 32
        let cellWidth = textSize.width + horizontalPadding
        let cellHeight: CGFloat = 36
        return CGSize(width: ceil(cellWidth), height: cellHeight)
    }
}

extension PopularLocationsVC: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView,numberOfRowsInSection section: Int) -> Int {
        return filteredLocations.count
    }
    func tableView(_ tableView: UITableView,cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PopularLocationListTVC",for: indexPath
        ) as! PopularLocationListTVC
        let location = filteredLocations[indexPath.row]
        cell.configure(_with: location)
        cell.delegate = self
        return cell
    }

    func tableView(_ tableView: UITableView,heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 338
    }
}

extension PopularLocationsVC {
    func updateTableViewHeight() {
        propertiesListTableView.layoutIfNeeded()
        let totalHeight = propertiesListTableView.contentSize.height
        propertiesListTableViewHeightConstraint.constant = totalHeight
        UIView.animate(withDuration: 0.25) {
            self.view.layoutIfNeeded()
        }
    }
}



extension PopularLocationsVC: PopularLocationListTVCDelegate {
    
    func didTapExploreProperties(for location: LocationDetail) {
        navigateToExplorePropertyList(with: location)
    }
    
    func navigateToExplorePropertyList(with location: LocationDetail) {
        let storyboard = UIStoryboard(name: "Home", bundle: nil)
        guard let exploreVC = storyboard.instantiateViewController(
            withIdentifier: "ExplorePropertyListVC"
        ) as? ExplorePropertyListVC else {
            print("Error: Could not find ExplorePropertyListVC")
            return
        }
        exploreVC.breadcrumbItems = [
            "Locations",
            "Damascus",
            "Abu Roummanah"
        ]
        exploreVC.modalPresentationStyle = .fullScreen
        present(exploreVC, animated: true)
    }
    
}

extension PopularLocationsVC {
    
    
    func setupDropDownMenus(){
        let usdAction = UIAction(
            title: "$",
            state: selectedCurrency == .usd ? .on : .off,
        ) { [weak self] _ in
            self?.selectedCurrency = .usd
            self?.setupDropDownMenus()
        }
        
        let sypAction = UIAction(
            title: "SYP",
            state: selectedCurrency == .syp ? .on : .off
        ){ [weak self] _ in
            self?.selectedCurrency = .syp
            self?.setupDropDownMenus()
        }
        
        selectPriceButton.menu = UIMenu(
            title: "Select Currency",
            children: [usdAction, sypAction]
        )
        
        selectPriceButton.showsMenuAsPrimaryAction = true
        
        // Language Menu
        let englishAction = UIAction(
            title: "English",
            state: selectedLanguage == .english ? .on : .off
        ) { [weak self] _ in
            
            self?.selectedLanguage = .english
            self?.setupDropDownMenus()
            
            // Handle language change
        }
        
        let arabicAction = UIAction(
            title: "Arabic",
            state: selectedLanguage == .arabic ? .on : .off
        ) { [weak self] _ in
            
            self?.selectedLanguage = .arabic
            self?.setupDropDownMenus()
            
            // Handle language change
        }
        
        selectLanguageButton.menu = UIMenu(
            title: "Select Language",
            children: [englishAction, arabicAction]
        )
        
        selectLanguageButton.showsMenuAsPrimaryAction = true
        
        selectPriceButton.setTitle(selectedCurrency.rawValue, for: .normal)
        selectLanguageButton.setTitle(selectedLanguage.rawValue , for: .normal)
        
        let buttonFont = UIFont.boldSystemFont(ofSize: 11)

        selectPriceButton.titleLabel?.font = buttonFont
        selectLanguageButton.titleLabel?.font = buttonFont
        
  
    }
}

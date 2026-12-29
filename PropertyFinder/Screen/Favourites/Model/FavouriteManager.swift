//
//  FavouriteManager.swift
//  PropertyFinder
//
//  Created by Toqsoft on 10/12/26.
//


import Foundation

final class FavouritesManager {

    static let shared = FavouritesManager()

    private let storageKey = "FavouriteItems"

    private init() {
        loadFavourites()
    }

    private(set) var favouriteItems: [FavouriteItem] = []

    // MARK: - Add Favourite

    func addFavourite(_ item: FavouriteItem) {

        guard !isFavourite(item) else { return }

        favouriteItems.append(item)
        saveFavourites()
    }

    // MARK: - Remove Favourite

    func removeFavourite(_ item: FavouriteItem) {

        favouriteItems.removeAll {
            $0.id == item.id
        }

        saveFavourites()
    }

    // MARK: - Check Favourite

    func isFavourite(_ item: FavouriteItem) -> Bool {

        favouriteItems.contains {
            $0.id == item.id
        }
    }

    // MARK: - Toggle Favourite

    func toggleFavourite(_ item: FavouriteItem) {

        if isFavourite(item) {
            removeFavourite(item)
        } else {
            addFavourite(item)
        }
    }

    // MARK: - Save UserDefaults

    private func saveFavourites() {

        do {
            let data = try JSONEncoder().encode(favouriteItems)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("Favourite save error:", error)
        }
    }

    // MARK: - Load UserDefaults

    private func loadFavourites() {

        guard let data = UserDefaults.standard.data(forKey: storageKey) else {
            return
        }

        do {
            favouriteItems = try JSONDecoder().decode(
                [FavouriteItem].self,
                from: data
            )
        } catch {
            print("Favourite load error:", error)
        }
    }
}

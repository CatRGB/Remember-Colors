//
//  CurrencyManager.swift
//  Remember Colors
//
//  Created by Josi Salehi on 09.05.25.
//

import Foundation
import Combine

class CurrencyManager: ObservableObject {
    private let defaults: UserDefaults
    
    @Published var coins: Int {
        didSet {
            defaults.set(coins, forKey: "coins")
        }
    }
    
    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        self.coins = defaults.integer(forKey: "coins")
    }
    
    func addCoins(_ amount: Int) {
        self.coins += amount
    }
    
    func spendCoins(_ amount: Int) -> Bool {
        if coins >= amount {
            coins -= amount
            return true
        } else {
            return false
        }
    }
}

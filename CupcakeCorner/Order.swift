//
//  Order.swift
//  CupcakeCorner
//
//  Created by Дарья on 01.08.2025.
//

import Foundation

@Observable
class Order: Codable {
    enum CodingKeys: String, CodingKey {
        case _type = "type"
        case _quantity = "quantity"
        case _specialRequestEnabled = "specialRequestEnabled"
        case _extraFrosting = "extraFrosting"
        case _addSprinkles = "addSprinkles"
        case _name = "name"
        case _streetAddress = "streetAddress"
        case _city = "city"
        case _zip = "zip"
    }
    
    static let types = ["Vanilla", "Chocolate", "Strawberry", "Rainbow"]
    private static let userDefaultsKey = "SavedOrder"
    
    var type = 0 {
        didSet {
            save()
        }
    }
    var quantity = 3 {
        didSet {
            save()
        }
    }
    
    var specialRequestEnabled = false {
        didSet {
            if specialRequestEnabled == false {
                extraFrosting = false
                addSprinkles = false
            }
            save()
        }
    }
    
    var extraFrosting = false {
        didSet {
            save()
        }
    }
    var addSprinkles = false{
        didSet {
            save()
        }
    }
    var name = "" {
        didSet {
            save()
        }
    }
    var streetAddress = "" {
        didSet {
            save()
        }
    }
    var city = "" {
        didSet {
            save()
        }
    }
    var zip = "" {
        didSet {
            save()
        }
    }
    
    var hasValidAddress: Bool {
        
        if name.isEmpty || streetAddress.isEmpty || city.isEmpty || zip.isEmpty {
            return false
        }
        
        let trimmedName = name.trimmingCharacters(in: .whitespaces)
        let trimmedStreetAddress = streetAddress.trimmingCharacters(in: .whitespaces)
        let trimmedCity = city.trimmingCharacters(in: .whitespaces)
        let trimmedZip = zip.trimmingCharacters(in: .whitespaces)
        
        if trimmedName.isEmpty || trimmedStreetAddress.isEmpty || trimmedCity.isEmpty || trimmedZip.isEmpty {
            return false
        }
        
        return true
    }
    
    var cost: Decimal {
        // 2$ per cake
        var cost = Decimal(quantity) * 2
        
        //complicated cakes cost more
        cost += Decimal(type) / 2
        
        // 1$/cake for extra frosting
        if extraFrosting {
            cost += Decimal(quantity)
        }
        
        // 0.5$/cake for sprinkles
        if addSprinkles {
            cost += Decimal(quantity) / 2
        }
        return cost
    }
    
    init() {
        if let savedData = UserDefaults.standard.data(forKey: Self.userDefaultsKey) {
            if let decodedOrder = try? JSONDecoder().decode(Order.self, from: savedData) {
                self.type = decodedOrder.type
                self.quantity = decodedOrder.quantity
                self.specialRequestEnabled = decodedOrder.specialRequestEnabled
                self.extraFrosting = decodedOrder.extraFrosting
                self.addSprinkles = decodedOrder.addSprinkles
                self.name = decodedOrder.name
                self.streetAddress = decodedOrder.streetAddress
                self.city = decodedOrder.city
                self.zip = decodedOrder.zip
                
                return
            }
        }
    }
    
    func save() {
        if let encoded = try? JSONEncoder().encode(self) {
            UserDefaults.standard.set(encoded, forKey: Self.userDefaultsKey)
            print("Order saved")
        } else {
            print("Failed to encode order")
        }
    }
}


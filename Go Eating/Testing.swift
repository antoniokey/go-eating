//
//  Testing.swift
//  Go Eating
//
//  Created by Anton Kalkou on 6.06.23.
//

import Foundation

protocol Testing {
    mutating func toggleValue()
}

struct Test: Testing {
    var toggle: Bool
    
    mutating func toggleValue() {
        toggle.toggle()
    }
}

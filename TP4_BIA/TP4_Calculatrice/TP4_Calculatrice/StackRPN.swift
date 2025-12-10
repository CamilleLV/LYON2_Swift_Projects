//
//  StackRPN.swift
//  TP4_Calculatrice
//
//  Created by Camille Laverie on 09/12/2025.
//

import Foundation

class StackRPN{
    var myArray: [NSNumber] = []
    
    func length() -> Int {
        return myArray.count
    }
    
    func push(aNumber: NSNumber) {
        myArray.append(aNumber)
    }
    
    func pop() -> NSNumber? {
        if myArray.isEmpty {
            return nil
        }
        return myArray.removeLast()
    }
    
    func clear() {
        myArray.removeAll()
    }
    
    func getElementWith(aShift: Int) -> NSNumber? {
        if aShift < myArray.count {
            return myArray[myArray.count - 1 - aShift]
        }
        return nil
    }
}



//
//  ViewController.swift
//  TP4_Calculatrice
//
//  Created by Camille Laverie on 09/12/2025.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet var inputDisplayLabel: UILabel!
    
    
    @IBOutlet var stackLine1: UILabel!
    @IBOutlet var stackLine2: UILabel!
    @IBOutlet var stackLine3: UILabel!
    @IBOutlet var stackLine4: UILabel!
    @IBOutlet var stackLine5: UILabel!
    
    var myStack: StackRPN = StackRPN()
    
    func displayStack() {
        stackLine1.text = myStack.getElementWith(aShift: 0)?.stringValue ?? ""
        stackLine2.text = myStack.getElementWith(aShift: 1)?.stringValue ?? ""
        stackLine3.text = myStack.getElementWith(aShift: 2)?.stringValue ?? ""
        stackLine4.text = myStack.getElementWith(aShift: 3)?.stringValue ?? ""
        stackLine5.text = myStack.getElementWith(aShift: 4)?.stringValue ?? ""
    }
    
    
    @IBAction func clickPoint(_ sender: Any) {
        if let text = inputDisplayLabel.text, !text.contains(".") {
            inputDisplayLabel.text = text + "."
        }
    }
    
    @IBAction func clickMul(_ sender: Any) {
        if myStack.length() >= 2 {
            if let value2 = myStack.pop()?.doubleValue,
               let value1 = myStack.pop()?.doubleValue {
                
                let value3 = value2 * value1
                
                myStack.push(aNumber: NSNumber(value: value3))
                inputDisplayLabel.text = ""
                displayStack()
            }
        }
    }
    
    @IBAction func clickDiv(_ sender: Any) {
        if myStack.length() >= 2 {
            if let value2 = myStack.pop()?.doubleValue,
               let value1 = myStack.pop()?.doubleValue {
                
                let value3 = value2 / value1
                
                myStack.push(aNumber: NSNumber(value: value3))
                inputDisplayLabel.text = ""
                displayStack()
            }
        }
    }
    
    @IBAction func clickMinus(_ sender: Any) {
        if myStack.length() >= 2 {
            if let value2 = myStack.pop()?.doubleValue,
               let value1 = myStack.pop()?.doubleValue {
                
                let value3 = value2 - value1
                
                myStack.push(aNumber: NSNumber(value: value3))
                inputDisplayLabel.text = ""
                displayStack()
            }
        }
    }
    
    @IBAction func clickAdd(_ sender: Any) {
        if myStack.length() >= 2 {
            if let value2 = myStack.pop()?.doubleValue,
               let value1 = myStack.pop()?.doubleValue {
            
            let value3 = value2 + value1
            
            myStack.push(aNumber: NSNumber(value: value3))
            inputDisplayLabel.text = ""
            displayStack()
            }
        }
        
    }
    
    @IBAction func clickDrop(_ sender: Any) {
        myStack.clear()
        displayStack()
}
    
    @IBAction func clickEnter(_ sender: Any) {
        
        if (inputDisplayLabel != nil) {
            let text = inputDisplayLabel.text ?? "Il n'y a rien d'inséré !"
            
            
            
            if text != "Il n'y a rien d'inséré !" && text != "" {
                let value = Double(text)!
                
                myStack.push(aNumber: NSNumber(value: value))
                
                inputDisplayLabel.text = ""
                displayStack()
            }
        } else {
            inputDisplayLabel.text = "Il n'y a rien d'inséré !"
        }
    }
    
    @IBAction func clickDigit(_ sender: UIButton) {
        let digit = String(sender.tag)
        
        if (inputDisplayLabel != nil) {
            inputDisplayLabel.text = (inputDisplayLabel.text ?? "0") + digit
        }
        
    }
    
    @IBAction func clickCos(_ sender: UIButton) {
        if myStack.length() >= 1 {
            if let value2 = myStack.pop()?.doubleValue {
            
            let value3 = cos(value2 * (Double.pi / 180))
            
            myStack.push(aNumber: NSNumber(value: value3))
            inputDisplayLabel.text = ""
            displayStack()
            }
        }
    }
    
    @IBAction func clickSin(_ sender: UIButton) {
        if myStack.length() >= 1 {
            if let value2 = myStack.pop()?.doubleValue {
            
            let value3 = sin(value2 * (Double.pi / 180))
            
            myStack.push(aNumber: NSNumber(value: value3))
            inputDisplayLabel.text = ""
            displayStack()
            }
        }
    }
    
    @IBAction func clickTan(_ sender: UIButton) {
        if myStack.length() >= 1 {
            if let value2 = myStack.pop()?.doubleValue {
            
            let value3 = tan(value2 * (Double.pi / 180))
            
            myStack.push(aNumber: NSNumber(value: value3))
            inputDisplayLabel.text = ""
            displayStack()
            }
        }
    }
    
    @IBAction func clickSqrt(_ sender: UIButton) {
        if myStack.length() >= 1 {
            if let value2 = myStack.pop()?.doubleValue {
            
            let value3 = sqrt(value2)
            
            myStack.push(aNumber: NSNumber(value: value3))
            inputDisplayLabel.text = ""
            displayStack()
            }
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        inputDisplayLabel.text = "" // Initialisation vide
        displayStack()
        // Do any additional setup after loading the view.
    }
    

}


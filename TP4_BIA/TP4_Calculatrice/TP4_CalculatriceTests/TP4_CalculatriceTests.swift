//
//  TP4_CalculatriceTests.swift
//  TP4_CalculatriceTests
//
//  Created by Camille Laverie on 09/12/2025.
//

import XCTest
@testable import TP4_Calculatrice

final class TP4_CalculatriceTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testExample() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
            
        //Tests que j'ai générés avec Gemini :
        
        // 1. Instancier la pile (Définir localement un objet StackRPN)
        var stack = StackRPN()
        
        // 2. Tester l'ajout (push)
        // On ajoute 10, puis 20stack.push(aNumber: 10)
        
        stack.push(aNumber: 10)
        stack.push(aNumber: 20)
        #expect(stack.getElementWith(aShift: 0) == 20)
        #expect(stack.getElementWith(aShift: 1) == 10)
        
        
        stack.push(aNumber: 10)
        stack.push(aNumber: 20)
        
        // 3. Tester la lecture sans suppression (getElementWith)
        // Shift 0 = le dernier entré (20)
        // Shift 1 = l'avant-dernier (10) [cite: 65]
        XCTAssertEqual(stack.getElementWith(aShift: 0), 20, "Le sommet de la pile devrait être 20")
        XCTAssertEqual(stack.getElementWith(aShift: 1), 10, "L'élément précédent devrait être 10")
        
        // Tester un index invalide (doit renvoyer nil)
        XCTAssertNil(stack.getElementWith(aShift: 5), "Un index trop grand doit renvoyer nil")
        
        // 4. Tester le retrait (pop)
        // Le premier pop doit renvoyer le DERNIER élément ajouté (20)
        let poppedValue1 = stack.pop()
        XCTAssertEqual(poppedValue1, 20, "Le premier pop doit renvoyer 20")
        
        // Le deuxième pop doit renvoyer 10
        let poppedValue2 = stack.pop()
        XCTAssertEqual(poppedValue2, 10, "Le deuxième pop doit renvoyer 10")
        
        // 5. Tester le cas vide
        // La pile est maintenant vide, pop() doit renvoyer nil
        XCTAssertNil(stack.pop(), "Une pile vide doit renvoyer nil")
        
        // 6. Tester clear (facultatif mais recommandé) [cite: 62]
        stack.push(aNumber: 5)
        stack.clear()
        XCTAssertNil(stack.pop(), "Après un clear, la pile doit être vide")
    }

    func testPerformanceExample() throws {
        // This is an example of a performance test case.
        self.measure {
            // Put the code you want to measure the time of here.
        }
    }

}

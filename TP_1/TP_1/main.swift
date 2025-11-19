//
//  main.swift
//  TP_1
//
//  Created by Camille Laverie on 14/11/2025.
//

import Foundation

print("Veuillez entrer votre nom : ")

let str = readLine()! //assume you enter your Name
print("Bonjour ",str)


let int1 = 0
let int2 = 3

var randomInt = Int.random(in: int1...int2)


print("Jouons au juste prix, j'ai choisi un chiffre entre ", int1, " et ", int2,", trouves-le !")
var variableChoisie = readLine()!

var nbTentative = 20
var compteur = 0

while  compteur < nbTentative{
    if Int(variableChoisie) != randomInt {
        compteur = compteur + 1
        print("---------------- ")
        print("Perdu ! Il te reste ", nbTentative - compteur,". Recommences:  ")
        variableChoisie = readLine()!
        print("---------------- ")
    } else {
        break
    }
    
}

print("---------------- ")
print("Bien joué ! C'était bien la valeur :  ", randomInt)
print("---------------- ")

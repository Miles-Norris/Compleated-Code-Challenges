//  🏔️ MTECH Code Challenge SF04: "Introduction Printer, Letter Counter, Number Adder"
//  Concept: Practice using string interpolation and basic functions

//  Instructions:
    //  Under each step below, write the required code.

import Foundation

//  1) Change the values below to your own name and age.
let name = "Miles"
let age = 17

//  2) Print a string introducing the user using the "name" and "age" variables. Use string interpolation
print("My name is \(name) and I am \(age).")

//  3) Create a function that takes in a word as a String. The function will return the number of letters in the string as an Int.

func letterCount(word: String) -> Int {
    return word.count
}

//  4) Create a function that takes in two Ints. The function will return the two Ints added together.
func addition(x: Int, y: Int) -> Int {
    return x + y
}

//  ⌺ Black Diamond Challenge:
    //  Create a function that prints the results of each step all at once.

results()

func results() {
    print("My name is \(name) and I am \(age) years old.")
    print(letterCount(word: "Programming"))
    print(addition(x: 6, y: 9))
}

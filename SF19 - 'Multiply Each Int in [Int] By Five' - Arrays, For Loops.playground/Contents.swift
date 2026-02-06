//  🏔️ MTECH Code Challenge SF10: "Name, Age, and Pi"
//  Concept: Practice looping over arrays

//  Instructions:
    //  Create a function that takes in an array of Int's as a parameter
    //  You will need to multiply each Int in the array by 5.
    //  The function will return the array of new Ints.

//  ⌺ Black Diamond Challenge:
    //  Create a second function for the same purpose. Return an array of Ints without using a for loop. (This will require a special method -- look it up!)

import Foundation

func multiplyEachByFive(arr: [Int]) -> [Int] {
    var newArr: [Int] = []
    
    for value in arr {
        newArr.append(value * 5)
    }
    
    return newArr
}

func multiplyEachByFive2(arr: [Int]) -> [Int] {
    let newArr = arr.map { element in
        return element * 5
    }
    
    return newArr
}

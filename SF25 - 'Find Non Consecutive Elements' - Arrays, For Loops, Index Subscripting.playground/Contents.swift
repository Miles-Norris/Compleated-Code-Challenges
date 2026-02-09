//  🏔️ MTECH Code Challenge SF16: "Find Non-Consecutive Elements"
//  Concept: Practice using subscripts to find a spcific value in an array; sort through complex logic to solve a problem

//  Instructions:
    //  Create a function that accepts an array and returns an optional Integer.
    //  Your task is to find the first element of an array that is not consecutive.
    //  By "not consecutive," we mean not exactly 1 larger than the previous element of the array.
    //  If the whole array is consecutive, then return nil.

//  Restrictions:
    //  The array will always have at least 2 elements and all elements will be numbers.
    //  The numbers will also all be unique and in ascending order.
    //  The numbers could be positive or negative and the first non-consecutive could be either too!

//  Examples:
    //  Input: [1,2,3,4,6,7,8]
        //  1 then 2 then 3 then 4 are all consecutive but 6 is not, so that's the first non-consecutive number.
    //  Output: 6

//  ⌺ Black Diamond Challenge:
    //  Create another function. This time, when a non-consecutive number is found, end the previous array and start a new one. Return an array of arrays of Integers where all the arrays of Integers now only have consecutive numbers.
        //  Input: [1,2,3,5,6,7,9,10,11]
        //  Output: [[1,2,3], [5,6,7], [9,10,11]]

import Foundation

print(findFirstNonConsecutive(listOfNumbers: [1, 2, 3, 4, 6, 7, 8]) ?? "All numbers are consecutive.")
print(seperateConsecutiveArrays(listOfNumbers: [1, 2, 3, 5, 6, 7, 9, 10, 11]) ?? "All numbers are consecutive.")

func findFirstNonConsecutive(listOfNumbers: [Int]) -> Int? {
    var currentNumber: Int? = nil
    
    for num in listOfNumbers {
        if let currentNum = currentNumber {
            if num == currentNum + 1 {
                currentNumber = num
            } else {
                return num
            }
        } else {
            currentNumber = num
        }
    }
    return nil
}

func seperateConsecutiveArrays(listOfNumbers: [Int]) -> [[Int]]? {
    var currentNumber: Int? = nil
    var newArray: [[Int]] = []
    var currentArray: [Int] = []
    
    for num in listOfNumbers {
        if let currentNum = currentNumber {
            if num == currentNum + 1 {
                currentArray.append(num)
                currentNumber = num
            } else {
                newArray.append(currentArray)
                currentArray.removeAll()
                currentNumber = num
                currentArray.append(num)
            }
        } else {
            currentArray.append(num)
            currentNumber = num
        }
    }
    
    if !currentArray.isEmpty {
        newArray.append(currentArray)
    }
    
    if !newArray.isEmpty {
        return newArray
    }
    
    return nil
}

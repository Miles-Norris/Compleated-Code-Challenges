//  🏔️ MTECH Code Challenge SF18: "Subset of an Array"
//  Concept: Practice accessing a set of data in an array that is not the entire array; practice using index subscripting

//  Instructions:
    //  Create a function take that takes an Array<Int> and an Int, n, and returns an Array<Int> containing the first up to n elements from the array.

//  Examples:
    //  Input: [15,5,6,7,2,3,45,12], 3
    //  Output: [15,5,6]

//  ⌺ Black Diamond Challenge:
    //  Create another function. This time, return the first and last n elements of the array. If the first and last n elements overlap (i.e., 3 first and 3 last in a 5 element array), return the whole array.

import Foundation

print(firstAndLastFromArray(array: [15, 5, 6, 7, 2, 3, 45, 12, 34, 5, 82, 6, 98, 23, 12, 45], n: 6))
print(firstFromArray(array: [15, 5, 6, 7, 2, 3, 45, 12, 34, 5, 82, 6, 98, 23, 12, 45], n: 6))

func firstFromArray(array: [Int], n: Int) -> [Int] {
    if n < 1 {
        return []
    }
    var newArray: [Int] = []
    for index in 1...n {
        newArray.append(array[index - 1])
    }
    return newArray
}
func firstAndLastFromArray(array: [Int], n: Int) -> [Int] {
    if n < 1 {
        return []
    }
    if n + n >= array.count {
        return array
    }
    var newArray: [Int] = []
    for index in 1...n {
        newArray.append(array[index - 1])
    }
    for index in 1...n {
        newArray.insert((array[array.count - index]), at: newArray.count + 1 - index)
    }
    return newArray
}

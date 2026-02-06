//  🏔️ MTECH Code Challenge SF11: "Evens and Odds"
//  Concept: Practice using for loops to iterate through an array; practice using the modulo operator to find evens and odds

//  Instructions:
//      1) Write a function that takes in an array of Int's
//          The function will not return anything
//      2) Loop through the array. If the number is even print "num: Even" If the number is odd print "num: Odd"
//      3) When printing, "num" should be replaced with the number

//  Examples:
//      Input:
//          [1,2,3]
//      Output:
//          "1: Odd"
//          "2: Even"
//          "3: Odd"

//  ⌺ Black Diamond Challenge:
//    Add another function. This time, take a minimum and maximum Int, then print every number in that range.
//      Input:
//          (min: 10, max: 13)
//      Output:
//          "10: Even"
//          "11: Odd"
//          "12: Even"
//          "13: Odd"

import Foundation
print(oddOrEven(numbers: [23, 88, 57, 33, 56, 100]))
print(oddOrEven2(min: 2, max: 9))
func oddOrEven(numbers: [Int]) {
    for num in numbers {
        if num % 2 == 1 {
            print("\(num): Odd")
        } else {
            print("\(num): Even")
        }
    }
}
func oddOrEven2(min: Int, max: Int) {
    for num in min...max {
        if num % 2 == 1 {
            print("\(num): Odd")
        } else {
            print("\(num): Even")
        }
    }
}

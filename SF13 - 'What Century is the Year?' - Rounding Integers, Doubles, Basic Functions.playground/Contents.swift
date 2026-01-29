//  🏔️ MTECH Code Challenge SF24: "Subset of an Array"
//  Concept: Move between mathematical and linguistic concerns using formulaic Swift code

//  Instructions:
//  Create a function that takes an integer representing a year as input, and outputs the century it is in.

//  Notes:
//  Remember, the first century spans from the year 1 up to and including the year 100, the second century - from the year 101 up to and including the year 200, etc.

//  Examples:
//  Input: 1752, Output: 18
//  Input: 1900, Output: 19
//  Input: 1601, Output: 17
//  Input: 2000, Output: 20

//  ⌺ Black Diamond Challenge:
//  Output the century as an ordinal number in a String. That means 21 becomes 21st, 4 becomes 4th, etc.

import Foundation

print(whatCentury(year: 21351))

func whatCentury(year: Int) -> String {
    let number1 = year / 100
    let isStartOfCentury = year % 100 == 0 ? true : false
    let suffix: String
    let number1String = isStartOfCentury ? String(number1) : String(number1 + 1)
    
    if year <= 0 {
        return "Invalid year"
    }
    
    if  number1String.hasSuffix("0") {
        suffix = "th"
    } else if number1String.hasSuffix("1") {
        suffix = number1String.hasSuffix("11") ? "th" : "st"
    } else if number1String.hasSuffix("2") {
        suffix = number1String.hasSuffix("12") ? "th" : "nd"
    } else if number1String.hasSuffix("3") {
        suffix = number1String.hasSuffix("13") ? "th" : "rd"
    } else {
        suffix = "th"
    }
                
    if year <= 100 {
        return "1st"
    } else if isStartOfCentury {
        return "\(number1)" + "\(suffix)"
    } else {
        return "\(number1 + 1)" + "\(suffix)"
    }
}

//  🏔️ MTECH Code Challenge SF32: "Formatting Currency"
//  Concept: Use string formatting to display a number in a specific format

//  Instructions:
    //  The company you work for has just been awarded a contract to build a payment gateway.
    //  In order to help move things along, you have volunteered to create a function that will take a float and return the amount formatting in dollars and cents.

//  Notes:
    //  The rest of your team will make sure that the argument is sanitized before being passed to your function, although you will need to account for adding trailing zeros if they are missing (though you won't have to worry about a dangling period).

// Examples:
    //  Input: 39.99, Output: "$39.99"
    //  Input: 3, Output: "$3.00"
    //  Input: 3.1, Output: "$3.10"

//  ⌺ Black Diamond Challenge:
    //  Create another function. Use a different method to convert the float to a currency than you did in the first.
    //  Look up the current conversion rate for USD -> JPY (yen). Create another function that will first convert the input to yen before outputting the formatted amount, prefixed with "¥" (the symbol for yen).

import Foundation

print(convertToDollars(65.66))
print(convertToDollars(62))
print(convertToDollars(198.0))
print(convertToYen(89.00))

func convertToDollars(_ input: Float) -> String {
    let numberToString = String(input)
    let numberToInt = Int(input)
    let IntToString = String(numberToInt)
    
    if numberToString.count == IntToString.count {
        return "$\(input)00"
    } else if numberToString.count == IntToString.count + 2 {
        return "$\(input)0"
    } else if numberToString.count == IntToString.count + 3 {
        return "$\(input)"
    } else {
        return "Too many decimals"
    }
}

func convertToYen(_ input: Float) -> String {
    let yen = Int(input * 158.28)
    return "¥\(yen)"
}

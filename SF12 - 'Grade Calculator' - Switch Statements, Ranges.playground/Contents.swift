//  🏔️ MTECH Code Challenge SF23: "Grade Calculator"
//  Concept: Practice using switch statements to process data into a different representation

//  Instructions:
    //  Complete the function so that it finds the average of the three scores passed to it and returns the letter value associated with that grade.

    //  Numerical Score     Letter Grade
    //  90 <= score <= 100      'A'
    //  80 <= score <  90       'B'
    //  70 <= score <  80       'C'
    //  60 <= score <  70       'D'
    //  0  <= score <  60       'F'
    
//  Notes:
    //  Tested values are all between 0 and 100. Theres is no need to check for negative values or values greater than 100.

//  Examples:
    //  Input: 100, 90, 80
    //  Math: (100 + 90 + 80) / 3 = 90
    //  Output: A

//  ⌺ Black Diamond Challenge:
    //  Add a "+" for scores ending in 7 or higher, and "-" for scores ending in 2 or lower. Do not output an A+, F+, or F-.

import Foundation

print(getGrade(78, 99, 54))



func getGrade(_ s1: Int, _ s2: Int, _ s3: Int) -> String {
  // Code here
    let gradeAverage = (s1 + s2 + s3) / 3
    
    switch gradeAverage {
    case 94...100:
        return "A"
    case 90...93:
        return "A-"
    case 87...89:
        return "B+"
    case 83...86:
        return "B"
    case 80...82:
        return "B-"
    case 77...79:
        return "C+"
    case 73...76:
        return "C"
    case 70...72:
        return "C-"
    case 67...69:
        return "D+"
    case 63...66:
        return "D"
    case 60...62:
        return "D-"
    case 0...60:
        return "F"
    default:
        return "Invalid Grade"
    }
 
}

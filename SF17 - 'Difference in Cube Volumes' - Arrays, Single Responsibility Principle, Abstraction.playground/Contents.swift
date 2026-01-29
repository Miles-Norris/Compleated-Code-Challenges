//  🏔️ MTECH Code Challenge SF17: "Difference in Cube Volumes"
//  Concept:  Practice converting mathematical functions into Swift code; practice avoiding reuse of code, instead abstracting code that needs to be reused into a separate function

//  Instructions:
    //  Create a program that will take two lists of integers, a and b.
    //  Each list will consist of 3 positive integers above 0, representing the dimensions of cuboids a and b.
    //  You must find the difference of the cuboids' volumes regardless of which is bigger.

//  Examples:
    //  Input: ([2, 2, 3], [5, 4, 1])
    //  Logic: Volume of cube a is 12, volume of cube b is 20. Therefore, should return 8.
    //  Output: 8

//  ⌺ Black Diamond Challenge:
    //  Return nil if the input is invalid (i.e., not enough or too many sides).
    //  Input: ([9,1],[3,4])
    //  Output: nil

import Foundation

if let volumeDifference1 = differenceInVolumes(cube1: [9,5,5], cube2: [8,5,4]) {
    print(volumeDifference1)
}
if let volumeDifference2 = differenceInVolumes(cube1: [6,3,4], cube2: [6,5]) {
    print(volumeDifference2)
}
if let volumeDifference3 = differenceInVolumes(cube1: [8,9,7], cube2: [8,9,7]) {
    print(volumeDifference3)
}

func differenceInVolumes(cube1: [Int], cube2: [Int]) -> Int? {
    if cube1.count < 3 || cube1.count > 3 || cube2.count < 3 || cube2.count > 3 {
        return nil
    }
    if cube1[0] < 1 || cube1[1] < 1 || cube1[2] < 1 || cube2[0] < 1 || cube2[1] < 1 || cube2[2] < 1{
        return nil
    }
    let cube1Volume = cube1[0] * cube1[1] * cube1[2]
    let cube2Volume = cube2[0] * cube2[1] * cube2[2]
    
    if cube1Volume > cube2Volume {
        return cube1Volume - cube2Volume
    } else if cube2Volume > cube1Volume {
        return cube2Volume - cube1Volume
    } else {
        return 0
    }
}

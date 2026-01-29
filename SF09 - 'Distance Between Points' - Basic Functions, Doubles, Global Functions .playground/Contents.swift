//  🏔️ MTECH Code Challenge SF09: "Distance Between Points"
//  Concept: Practice converting mathematical formulae into Swift functions and working with doubles.

//  Instructions:
    //  Create a function that finds the distance between two points on an x,y plane.
    //  The function will take in 4 paramaters as doubles (x1,y1,x2,y2)
    //  It will return the distance as a double
    //  Most likely you do not know the formula for finding the distance between two points. Google it.
struct Point {
    var x: Double
    var y: Double
}

var pointA = Point(x: 50.34, y: 12.3)
var pointB = Point(x: 37.22, y: 89.00)

func calculateDistance(point1: Point, point2: Point) -> Double {
    let distance = (pow((point1.x - point2.x), 2) + pow((point1.y - point2.y), 2)).squareRoot()
    return distance
}

print(calculateDistance(point1: pointA, point2: pointB))

//  ⌺ Black Diamond Challenge:
    //  Create a struct called "Point" that holds the x and y values of each point, then use instances of Point to calculate the distance.

import Foundation


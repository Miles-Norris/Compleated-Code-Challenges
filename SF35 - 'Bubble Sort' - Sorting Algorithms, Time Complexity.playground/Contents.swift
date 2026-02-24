//  🏔️ MTECH Code Challenge SF35: "Bubble Sort" 🫧
//  Concept: Learn about sorting algorithms and build one of the simpler, though less efficient ones; gain a brief introduction to sorting algorithms and time complexity

//  Instructions:
    //  Create a function that takes in an array of Ints.
    //  You are to sort this array without using the built in .sort() method.
    //  Implement a bubble sort. A visual example of what a bubble sort is is shown here: 🔗https://en.wikipedia.org/wiki/Bubble_sort#/media/File:Bubble-sort-example-300px.gif
    //  Return the sorted array

//  Examples:
    //  Input: [15, 5, 6, 7, 2, 3, 45, 12]
    //  Output: [2, 3, 5, 6, 7, 12, 15, 45]

//  ⌺ Black Diamond Challenge:
    //  Sorting algorthims are implemented by Swift under the hood so that you will not need to know them directly. Still, you may have occasion in your future as a coder in which you will need to know more.
    //  Browse through the Wikipedia page for sorting algorithms: 🔗https://en.wikipedia.org/wiki/Sorting_algorithm
    //  This is an article with complicated computer science theory; you do not need to understand the entire history of computing after reading one Wiki page. Take notes in a comment in this challenge on what you do glean and learn about the different sorting algorithms as you skim through.

import Foundation

print(sortByNumberSize(numbers: [15, 5, 6, 7, 2, 3, 45, 12]))

func sortByNumberSize(numbers: [Int]) -> [Int] {
    var newArr: [Int] = numbers
    var needsSorting = true
    repeat {
        for (index, number) in newArr.enumerated() {
            guard index != numbers.count - 1 else {
                needsSorting = false
                break
            }
            if number > newArr[index + 1] {
                needsSorting = true
                break
            }
        }
        if needsSorting {
            for (index, number) in newArr.enumerated() {
                guard index != numbers.count - 1 else {
                    break
                }
                if number > newArr[index + 1] {
                    let removedValue = newArr.remove(at: index + 1)
                    newArr.insert(removedValue, at: index)
                }
            }
        }
    } while needsSorting
    return newArr
}

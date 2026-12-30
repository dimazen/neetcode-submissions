class Solution {
    func threeSum(_ numbers: [Int]) -> [[Int]] {
        if numbers.count < 3 {
            return []
        }

        var result: [[Int]] = []
        let numbers = numbers.sorted()

        for i in 0..<numbers.count - 2 {
            if i > 0 && numbers[i] == numbers[i - 1] {
                continue
            }

            let targetSum = numbers[i]

            var left = i + 1
            var right = numbers.count - 1

            while left < right {
                let sum = targetSum + numbers[left] + numbers[right]

                if sum > 0 {
                    right -= 1
                } else if sum < 0 {
                    left += 1
                } else {
                    result.append([targetSum, numbers[left], numbers[right]])

                    left += 1

                    while left < right, numbers[left] == numbers[left - 1] {
                        left += 1
                    }
                }
            }
        }

        return result
    }
}

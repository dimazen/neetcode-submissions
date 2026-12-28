class Solution {
    func twoSum(_ numbers: [Int], _ target: Int) -> [Int] {
        if numbers.count < 2 {
            return [0]
        }

        var left = 0
        var right = numbers.count - 1

        while (left < right) {
            let sum = numbers[left] + numbers[right]

            if sum > target {
                right -= 1
            } else if sum < target {
                left += 1
            } else {
                return [left + 1, right + 1]
            }
        }

        return [0]
    }
}

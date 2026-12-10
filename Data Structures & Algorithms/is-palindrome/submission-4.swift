class Solution {
    func isPalindrome(_ s: String) -> Bool {
    if s.isEmpty {
            return false
        }

        if s.count == 1 {
            return true
        }

        var lhsIndex = s.startIndex
        var rhsIndex = s.index(before: s.endIndex)
        var isValid = true

        while isValid && lhsIndex < rhsIndex {
            while lhsIndex < rhsIndex && !s[lhsIndex].isLetter && !s[lhsIndex].isNumber {
                lhsIndex = s.index(after: lhsIndex)
            }

            while lhsIndex < rhsIndex && !s[rhsIndex].isLetter && !s[rhsIndex].isNumber {
                rhsIndex = s.index(before: rhsIndex)
            }

            if lhsIndex >= rhsIndex {
                break
            }

            isValid = s[lhsIndex].lowercased() == s[rhsIndex].lowercased()

            if isValid {
                lhsIndex = s.index(after: lhsIndex)
                rhsIndex = s.index(before: rhsIndex)
            }
        }

        return isValid
    }
}

// [z,x,y,z,x,y,z]
//  |
//        | 

class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var chrs = Array(s)
        var unique: Set<Character> = []
        var left = 0 
        var longest = 0

        for right in 0..<chrs.count {
            let chr = chrs[right]

            while unique.contains(chr) {
                unique.remove(chrs[left])
                left += 1
            }

            unique.insert(chr)
            longest = max(longest, (right - left) + 1)
        }

        return longest 
    }
}

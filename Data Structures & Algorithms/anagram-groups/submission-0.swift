

class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var group: [[Character: Int] : [String]] = [:]
        
        for str in strs {
            var count: [Character: Int] = [:]
            for chr in str {
                count[chr, default: 0] += 1
            }
            group[count, default: []].append(str)
        }
        return Array(group.values)
    }
}

class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        guard s.count == t.count else { return false }
        var count: [Character: Int] = [:]

        var s = Array(s), t = Array(t)
        var index = 0

        for i in 0..<s.count {
            count[s[i], default: 0] += 1
            count[t[i], default: 0] -= 1
        }
        
        return count.values.allSatisfy { $0 == 0 }
    }
}

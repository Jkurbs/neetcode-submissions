class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var frequency: [Int: Int] = [:]
        nums.forEach { frequency[$0, default: 0] += 1 }
        return frequency.sorted(by: { $0.value > $1.value })
            .prefix(k)
            .map { $0.key }
    }
}

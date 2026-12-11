class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var store: [Int: Int] = [:]
        for i in 0..<nums.count {
            let diff = target - nums[i] 
            if let index = store[diff] {
                return [index, i]
            } 
            store[nums[i]] = i
        }
        return []
    }
}

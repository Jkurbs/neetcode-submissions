/*
[-1,0,1,2,-1,-4]
  
*/

class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        guard nums.count >= 3 else { return [] }
        
        let nums = nums.sorted() 
        var result: Set<[Int]> = []

        for i in 0..<nums.count - 2 {
            if nums[i] > 0 { break }
            if i > 0 && nums[i] == nums[i - 1] { continue }

            var left = i + 1, right = nums.count - 1

            while left < right {
                let sum = nums[i] + nums[left] + nums[right]
                if sum == 0 {
                    result.insert([nums[i], nums[left], nums[right]])
                    left += 1 
                    right -= 1
                } else if sum < 0 {
                    left += 1
                } else {
                    right -= 1
                }
            }
        }

        return Array(result)
    }
}

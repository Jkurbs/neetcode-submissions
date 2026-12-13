class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        let n = nums.count 
        var leftProduct = Array(repeating: 1, count: n)
        var rightProduct = Array(repeating: 1, count: n)

        for i in 1..<n {
            leftProduct[i] = leftProduct[i - 1] * nums[i - 1]
        }

        for i in (0..<n - 1).reversed() {
            rightProduct[i] = rightProduct[i + 1] * nums[i + 1]
        }

        return zip(leftProduct, rightProduct).map { $0 * $1 }
    }
}

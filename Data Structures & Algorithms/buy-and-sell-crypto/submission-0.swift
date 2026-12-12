
// [10,1,5,6,7,1]
//   ^

class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        var mininum = Int.max, profit = Int.min
        for i in 0..<prices.count {
            mininum = min(mininum, prices[i])
            profit = max(profit, prices[i] - mininum)
        }
        return profit
    }
}

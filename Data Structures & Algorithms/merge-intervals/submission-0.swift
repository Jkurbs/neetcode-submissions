// [[1,3],[1,5],[6,7]]
//   ^        

class Solution {
    func merge(_ intervals: [[Int]]) -> [[Int]] {
        var intervals = intervals.sorted { $0[0] < $1[0] }
        var result = [intervals[0]]

        for interval in intervals.dropFirst() {
            if result[result.count - 1][1] >= interval[0] {
                result[result.count - 1][1] = max(result[result.count - 1][1], interval[1])
            } else {
                result.append(interval)
            }
        }
        return result
    }
}

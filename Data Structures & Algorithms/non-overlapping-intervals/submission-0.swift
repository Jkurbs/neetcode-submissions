class Solution {
    func eraseOverlapIntervals(_ intervals: [[Int]]) -> Int {
        let intervals = intervals.sorted { $0[0] < $1[0] }
        var last = intervals[0][1]
        var removal = 0

        for interval in intervals.dropFirst() {
            if interval[0] < last {
                removal += 1
                last = min(last, interval[1])
            } else {
                last = interval[1]
            }
        }

        return removal
    }
}

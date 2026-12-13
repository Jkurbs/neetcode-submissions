/**
 * Definition of Interval:
 * class Interval {
 *     var start: Int
 *     var end: Int
 *     init(_ start: Int, _ end: Int) {
 *         self.start = start
 *         self.end = end
 *     }
 * }
 */

class Solution {
    func canAttendMeetings(_ intervals: [Interval]) -> Bool {
        guard !intervals.isEmpty else { return true }
        let intervals = intervals.sorted (by: { $0.start < $1.start })
        var current = intervals[0]

        for interval in intervals.dropFirst() {
            if interval.start < current.end {
                return false
            } else {
                current = interval
            }
        }

        return true
    }
}

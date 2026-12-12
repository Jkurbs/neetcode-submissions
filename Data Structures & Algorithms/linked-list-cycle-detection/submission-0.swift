/**
 * Definition for singly-linked list.
 * class ListNode {
 *     var val: Int
 *     var next: ListNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.next = nil
 *     }
 * }
 */

class Solution {
    func hasCycle(_ head: ListNode?) -> Bool {

        var fast = head 
        var next = head 

        while fast != nil && fast?.next != nil {
            fast = fast?.next?.next 
            next = next?.next 

            if fast === next {
                return true
            }
        }
        return false
    }
}

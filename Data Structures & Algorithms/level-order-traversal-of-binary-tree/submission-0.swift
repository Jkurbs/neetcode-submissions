/**
 * Definition for a binary tree node.
 * class TreeNode {
 *     var val: Int
 *     var left: TreeNode?
 *     var right: TreeNode?
 *     init(_ val: Int) {
 *         self.val = val
 *         self.left = nil
 *         self.right = nil
 *     }
 * }
 */

class Solution {
    func levelOrder(_ root: TreeNode?) -> [[Int]] {
        guard let root = root else { return [] }
        var result: [[Int]] = []
        var queue = [root]

        while !queue.isEmpty {

            result.append(queue.map { $0.val })
        
            var nextNode: [TreeNode] = []
            for node in queue {
                if let left = node.left { 
                    nextNode.append(left)
                }
                if let right = node.right { 
                    nextNode.append(right)
                }
            }
            queue = nextNode
        }

        return result
    }
}

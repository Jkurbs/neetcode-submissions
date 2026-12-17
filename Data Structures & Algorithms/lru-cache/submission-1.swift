class Node {
    let key: Int 
    var val: Int 
    weak var prev: Node? 
    var next: Node? 

    init(key: Int = 0, val: Int = 0) {
        self.key = key
        self.val = val 
    }
}

class LRUCache {

    let capacity: Int
    var cache: [Int: Node] = [:]

    private let headDummy = Node()
    private let tailDummy = Node()

    init(_ capacity: Int) {
        self.capacity = capacity
        headDummy.next = tailDummy
        tailDummy.prev = headDummy
    }

    func get(_ key: Int) -> Int {
        guard let node = cache[key] else { return -1 }
        moveToBack(node)
        return node.val
    }

    func put(_ key: Int, _ value: Int) {
        if let existingValue = cache[key] {
            existingValue.val = value
            cache[key]! = existingValue
            moveToBack(existingValue)
            return
        }
 
        let newNode = Node(key: key, val: value)
        cache[key, default: Node()] = newNode
        append(newNode)

        if cache.count > self.capacity, let oldValue = self.headDummy.next {
            cache.removeValue(forKey: oldValue.key)
            headDummy.next = oldValue.next 
            oldValue.next?.prev = headDummy
        }
    }
}

private extension LRUCache {
    func remove(_ node: Node) {
        node.prev?.next = node.next
        node.next?.prev = node.prev
    }

    func append(_ node: Node) {
        let prev = tailDummy.prev 
        prev?.next = node 
        node.prev = prev
        node.next = tailDummy
        tailDummy.prev = node
    }

    func moveToBack(_ node: Node) {
        remove(node)
        append(node)
    }
}

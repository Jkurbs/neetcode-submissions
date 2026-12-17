
struct Heap<Element: Equatable> {
    let sort: (Element, Element) -> Bool 
    var elements: [Element] = []

    init(sort: @escaping (Element, Element) -> Bool) { 
        self.sort = sort
    }

    init(sort: @escaping (Element, Element) -> Bool, elements: [Element] = []) {
        self.sort = sort 
        self.elements = elements

        if !elements.isEmpty {
            for i in stride(from: elements.count / 2 - 1, through: 0, by: -1) {
                siftDown(from: i)
            }
        }
    }

    var isEmpty: Bool { elements.isEmpty }
    var count: Int { elements.count }
    var peek: Element? { elements.first }

    func leftChildIndex(forParentAt index: Int) -> Int { (2 * index) + 1 }
    func rightChildIndex(forParentAt index: Int) -> Int { (2 * index) + 2 }
    func parentIndex(forChildAt index: Int) -> Int { (index - 1) / 2 }

    mutating func insert(_ element: Element) {
        elements.append(element)
        siftUp(from: count - 1)
    }

    mutating func remove() -> Element? {
        guard !isEmpty else { return nil }
        elements.swapAt(0, count - 1) 
        defer { siftDown(from: 0) }
        return elements.removeLast()
    }

    mutating func siftUp(from index: Int) {
        var child = index 
        var parent = parentIndex(forChildAt: child)

        while child > 0 && sort(elements[child], elements[parent]) {
            elements.swapAt(child, parent)
            child = parent 
            parent = parentIndex(forChildAt: child)
        }
    }

    mutating func siftDown(from index: Int) {
        var parent = index 
        while true {
            let left = leftChildIndex(forParentAt: parent)
            let right = rightChildIndex(forParentAt: parent)

            var candidate = parent
            if left < count && sort(elements[left], elements[candidate]) {
                candidate = left
            }

            if right < count && sort(elements[right], elements[candidate]) {
                candidate = right
            }

            if candidate == parent {
                return
            }

            elements.swapAt(candidate, parent)
            parent = candidate
        }
    }
}

class MedianFinder {

    var min = Heap<Int>(sort: >)
    var max = Heap<Int>(sort: <)

    func addNum(_ num: Int) {
        min.insert(num)

        if let leftTop = min.peek, let rightTop = max.peek, leftTop > rightTop {
            if let moved = min.remove() {
                max.insert(moved)
            }
        }

        if min.count > max.count + 1, let moved = min.remove() {
            max.insert(moved)
        } else if max.count > min.count + 1, let moved = max.remove() {
            min.insert(moved)
        }
    }

    func findMedian() -> Double {
        if min.count > max.count {
            return Double(min.peek ?? 0)
        } else if max.count > min.count {
            return Double(max.peek ?? 0)
        } else {
            guard let minPeek = min.peek, let maxPeek = max.peek else { return 0.0 }
            return Double(minPeek + maxPeek) / 2.0
        }
    }
}

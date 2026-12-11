class Solution {


    var coded: [String: [String]] = [:]

    func encode(_ strs: [String]) -> String {
        let string = strs.joined(separator: " ")
        guard coded[string] == nil else { return string }
        coded[string] = strs
        return string
    }

    func decode(_ str: String) -> [String] {
        guard let strs = coded[str] else { return [] }
        return strs
    }
}

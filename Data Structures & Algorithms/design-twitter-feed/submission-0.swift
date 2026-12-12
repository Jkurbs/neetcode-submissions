class Twitter {

    struct Tweet {
        let id: Int 
        let timestamp: Int
    }

    struct User {
        let id: Int
        var tweets: [Tweet] = []
        var following: Set<Int> = []
    }

    var users: [Int: User] = [:]

    var timestamp = 0

    func postTweet(_ userId: Int, _ tweetId: Int) {
        let tweet = Tweet(id: tweetId, timestamp: timestamp)
        
        if users[userId] == nil {
            users[userId] = User(id: userId)
        }
        users[userId]!.tweets.append(tweet)
        timestamp += 1
    }

    func getNewsFeed(_ userId: Int) -> [Int] {
        guard let user = users[userId] else { return [] }
        var followees = user.following
        followees.insert(userId)

        var candidates: [Tweet] = []
        for fId in followees {
            if let tweets = users[fId]?.tweets {
                candidates.append(contentsOf: tweets)
            }
        }
        return candidates.sorted(by: { $0.timestamp > $1.timestamp }).prefix(10).map { $0.id }
    }

    func follow(_ followerId: Int, _ followeeId: Int) {
        if users[followerId] == nil {
            users[followerId] = User(id: followerId)
        }
        users[followerId]!.following.insert(followeeId)
    }

    func unfollow(_ followerId: Int, _ followeeId: Int) {
        guard var user = users[followerId] else { return }
        user.following.remove(followeeId)
        users[followerId] = user
    }
}
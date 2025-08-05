struct Order: Identifiable, Codable {
    var id: String
    var userId: String
    var items: [MenuItem]
    var totalPrice: Double
    var status: String // pending, confirmed, delivered
    var timestamp: Date
}

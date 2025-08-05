struct Restaurant: Identifiable, Codable {
    var id: String
    var name: String
    var cuisine: String
    var rating: Double
    var distance: Double
    var imageURL: String
    var menu: [MenuItem]
}

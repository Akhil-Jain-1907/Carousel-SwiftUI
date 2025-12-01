import SwiftUI


/// If you need more than just image names (e.g., titles, descriptions)
/// you can create a custom model like this:
struct CarouselItemModel: Identifiable {
    let id = UUID()
    let imageName: String
    let title: String
    let subtitle: String?
    
    init(imageName: String, title: String, subtitle: String? = nil) {
        self.imageName = imageName
        self.title = title
        self.subtitle = subtitle
    }
}

// Sample data with models
extension CarouselItemModel {
    static let sampleDestinations = [
        CarouselItemModel(imageName: "globe.americas.fill", title: "Americas", subtitle: "Explore the New World"),
        CarouselItemModel(imageName: "globe.europe.africa.fill", title: "Europe & Africa", subtitle: "Rich History"),
        CarouselItemModel(imageName: "globe.asia.australia.fill", title: "Asia Pacific", subtitle: "Ancient Cultures"),
        CarouselItemModel(imageName: "airplane", title: "Flights", subtitle: "Book Now"),
        CarouselItemModel(imageName: "car.fill", title: "Rentals", subtitle: "Drive Anywhere")
    ]
}


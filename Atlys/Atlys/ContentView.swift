import SwiftUI

struct ContentView: View {
    let carouselItems = [
        "globe.americas.fill",
        "globe.europe.africa.fill",
        "globe.asia.australia.fill",
        "airplane",
        "car.fill"
    ]
    
    @State private var selectedIndex: Int = 2
    @State private var selectedImageName: String = ""
    
    var body: some View {
        VStack(spacing: 0) {
            VStack(spacing: 12) {
                Text("Atlys Carousel Demo")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .padding(.top, 20)
                
                Text("Explore Destinations")
                    .font(.title3)
                    .foregroundColor(.secondary)
                
                if !selectedImageName.isEmpty {
                    Text("Selected: \(selectedImageName)")
                        .font(.caption)
                        .foregroundColor(.blue)
                        .padding(.top, 4)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.bottom, 16)
            .background(Color(.systemBackground))
            
            CarouselView(
                items: carouselItems,
                onItemSelected: { index, imageName in
                    selectedIndex = index
                    selectedImageName = imageName
                },
                onPageChanged: { index in
                    print("Page: \(index)")
                }
            )
            
            
            VStack(spacing: 12) {
                Divider()
                
                Text("Destination #\(selectedIndex + 1)")
                    .font(.headline)
                    .padding(.top, 8)
                
                HStack(spacing: 20) {
                    VStack {
                        Image(systemName: "star.fill")
                            .font(.title)
                            .foregroundColor(.yellow)
                        Text("Rating")
                            .font(.caption)
                    }
                    
                    VStack {
                        Image(systemName: "heart.fill")
                            .font(.title)
                            .foregroundColor(.red)
                        Text("Favorites")
                            .font(.caption)
                    }
                    
                    VStack {
                        Image(systemName: "paperplane.fill")
                            .font(.title)
                            .foregroundColor(.blue)
                        Text("Share")
                            .font(.caption)
                    }
                }
                .padding(.vertical, 12)
                
                Button(action: {}) {
                    Text("Book Now")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.bottom, 20)
            }
            .frame(maxWidth: .infinity)
            .background(Color(.systemBackground))
        }
        .background(Color(.systemGroupedBackground))
    }
}

#Preview {
    ContentView()
}

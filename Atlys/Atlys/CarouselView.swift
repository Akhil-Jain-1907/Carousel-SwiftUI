import SwiftUI

struct CarouselView: View {
    let items: [String]
    
    weak var delegate: (any CarouselDelegate)?
    var onItemSelected: ((Int, String) -> Void)?
    var onPageChanged: ((Int) -> Void)?
    
    @State private var currentIndex: Int? = nil
    @State private var previousIndex: Int? = nil
    
    private let defaultHeight: CGFloat = 250
    
    var body: some View {
        GeometryReader { geometry in
            let screenWidth = geometry.size.width
            let availableHeight = geometry.size.height
            let maxCardHeight = min(availableHeight - 50, defaultHeight * 0.75)
            let cardSize = min(maxCardHeight, screenWidth * 0.6)
            let sideInset = (screenWidth - cardSize) / 2
            
            VStack(spacing: 16) {
                ScrollView(.horizontal, showsIndicators: false) {
                    LazyHStack(spacing: 0) {
                        ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                            GeometryReader { geo in
                                let midX = geo.frame(in: .global).midX
                                let screenCenter = screenWidth / 2
                                let distance = abs(midX - screenCenter)
                                let normalizedDistance = distance / screenWidth
                                let scale = max(0.85, 1.0 - normalizedDistance * 0.3)
                                
                                CarouselCard(imageName: item, size: cardSize)
                                    .scaleEffect(scale)
                            }
                            .frame(width: cardSize, height: cardSize)
                            .id(index)
                            .scrollTransition { content, phase in
                                content.opacity(phase.isIdentity ? 1.0 : 0.8)
                            }
                        }
                    }
                    .scrollTargetLayout()
                }
                .scrollTargetBehavior(.viewAligned)
                .scrollPosition(id: $currentIndex)
                .safeAreaPadding(.horizontal, sideInset)
                .frame(height: cardSize)
                
                PageControl(numberOfPages: items.count, currentPage: currentIndex ?? 0)
                    .padding(.bottom, 8)
            }
        }
        .frame(maxWidth: .infinity, idealHeight: defaultHeight + 50)
        .onAppear {
            if currentIndex == nil {
                currentIndex = items.count / 2
            }
        }
        .onChange(of: currentIndex) { oldValue, newValue in
            if let newValue = newValue, newValue != previousIndex {
                previousIndex = newValue
                delegate?.carouselDidChangePage(to: newValue)
                onPageChanged?(newValue)
                
                if newValue < items.count {
                    let imageName = items[newValue]
                    delegate?.carouselDidSelectItem(at: newValue, imageName: imageName)
                    onItemSelected?(newValue, imageName)
                }
            }
        }
    }
}

struct CarouselCard: View {
    let imageName: String
    let size: CGFloat
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(LinearGradient(
                    colors: [Color.blue.opacity(0.6), Color.purple.opacity(0.6)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                ))
            
            Image(systemName: imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .foregroundColor(.white)
                .padding(size * 0.2)
        }
        .frame(width: size, height: size)
        .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 5)
    }
}

struct PageControl: View {
    let numberOfPages: Int
    let currentPage: Int
    
    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<numberOfPages, id: \.self) { index in
                Circle()
                    .fill(index == currentPage ? Color.primary : Color.secondary.opacity(0.3))
                    .frame(width: index == currentPage ? 8 : 6, height: index == currentPage ? 8 : 6)
                    .animation(.easeInOut(duration: 0.2), value: currentPage)
            }
        }
    }
}

#Preview {
    CarouselView(items: ["globe.americas.fill", "airplane", "car.fill"])
}

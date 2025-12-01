import SwiftUI

protocol CarouselDelegate: AnyObject {
    func carouselDidSelectItem(at index: Int, imageName: String)
    func carouselDidChangePage(to index: Int)
}

extension CarouselDelegate {
    func carouselDidSelectItem(at index: Int, imageName: String) {}
    func carouselDidChangePage(to index: Int) {}
}

protocol CarouselDataSource {
    var numberOfItems: Int { get }
    func imageName(at index: Int) -> String
    func allItems() -> [String]
}

extension CarouselDataSource {
    func allItems() -> [String] {
        (0..<numberOfItems).map { imageName(at: $0) }
    }
}


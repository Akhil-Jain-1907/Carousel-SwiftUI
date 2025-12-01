# Carousel View

A simple carousel for iOS that shows 3 items at once with the middle one bigger.

## What was needed

- Pan gesture scrolling 
- Snap to center when you lift your finger
- No gaps between cards
- Middle card zooms in as it reaches center
- Side cards visible but smaller
- Works with different screen sizes
- Square cards (1:1 ratio)
- 250pt height by default

## How it works

Used `ScrollView` with `LazyHStack` for the items. Each item takes full screen width but the card inside is smaller so you can see the sides.

The zoom effect calculates distance from screen center and adjusts the scale. Closer to center = bigger scale (1.0), further away = smaller (0.85).

For pagination, used `.scrollTargetBehavior(.viewAligned)` which makes it snap to items automatically.

## Files

`CarouselView.swift` - main carousel with the scroll logic
`CarouselCard.swift` - individual card design  
`PageControl.swift` - dots at bottom
`CarouselDelegate.swift` - callbacks when items change
`ContentView.swift` - example usage

## Usage

```swift
let items = ["globe.americas.fill", "airplane", "car.fill"]
CarouselView(items: items)
```

To get callbacks:
```swift
CarouselView(
    items: items,
    onItemSelected: { index, name in
        // do something
    }
)
```

## Requirements

iOS 17+ for the scroll APIs

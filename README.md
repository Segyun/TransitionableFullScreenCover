# TransitionableFullScreenCover

[![Swift](https://img.shields.io/badge/Swift-5.9+-orange.svg)](https://swift.org)
[![iOS](https://img.shields.io/badge/iOS-14.0+-blue.svg)](https://developer.apple.com/ios/)
[![SPM](https://img.shields.io/badge/Swift_Package_Manager-compatible-green.svg)](https://swift.org/package-manager/)
[![License](https://img.shields.io/badge/License-MIT-lightgrey.svg)](LICENSE)

**TransitionableFullScreenCover** allows you to apply transition animations when presenting a FullScreenCover in SwiftUI.

## Demo

<p align="center">
  <img width=256 src="https://github.com/user-attachments/assets/c34fb952-e906-4802-a5ba-98e41276b8f8">
</p>

## Installation

### Swift Package Manager

```
https://github.com/Segyun/TransitionableFullScreenCover.git
```

## Usage

This modifier extends the standard full screen cover functionality by adding a `transition` parameter, enabling custom entrance and exit animations.

```Swift
Button("Show") {
    isPresented = true
}
.fullScreenCover(
    isPresented: $isPresented,
    onDismiss: nil,
    transition: .scale // <-- Some Transition
) {
    Button("Hide") {
        isPresented = false
    }
}
```

## Example Code

The [Example project](Example) demonstrates how to use TransitionableFullScreenCover with various transition animations. It includes sample implementations showing different presentation and dismissal effects.

## License

This library is released under the MIT License. See [LICENSE](LICENSE) for details.

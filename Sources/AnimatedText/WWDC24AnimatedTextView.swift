import SwiftUI

/// A SwiftUI view that renders text with a character-by-character animated font transition,
/// inspired by the WWDC24 typography animation style.
///
/// Each character independently animates its font size, weight, and width,
/// creating a ripple-like effect across the entire string.
///
/// ```swift
/// @State private var toggle = false
///
/// WWDC24AnimatedTextView("Hello!", toggle: toggle)
///
/// Button("Animate") { toggle.toggle() }
/// ```
public struct WWDC24AnimatedTextView: View {
    var text: String
    var animation: Animation
    var targetFontSize: CGFloat
    var minimumFontSize: CGFloat
    var targetFontWeight: Font.Weight
    var minimumFontWeight: Font.Weight
    var targetFontWidth: Font.Width
    var minimumFontWidth: Font.Width
    var delayBetweenSwitch: Double
    var delayBetweenCharacter: Double
    var toggle: Bool

    @StateObject private var fontSettings: FontSettings

    /// Creates an animated text view.
    ///
    /// - Parameters:
    ///   - text: The string to display and animate.
    ///   - toggle: Flip this value to trigger one full animation cycle (thin → bold).
    ///   - animation: The SwiftUI animation curve applied to each character. Defaults to `.easeInOut`.
    ///   - targetFontSize: Font size in the "large" state. Defaults to `40`.
    ///   - minimumFontSize: Font size in the "small" state. Defaults to `30`.
    ///   - targetFontWeight: Font weight in the "bold" state. Defaults to `.semibold`.
    ///   - minimumFontWeight: Font weight in the "thin" state. Defaults to `.ultraLight`.
    ///   - targetFontWidth: Font width in the "wide" state. Defaults to `.expanded`.
    ///   - minimumFontWidth: Font width in the "narrow" state. Defaults to `.compressed`.
    ///   - delayBetweenSwitch: Seconds to wait between the two animation phases. Defaults to `3`.
    ///   - delayBetweenCharacter: Total seconds spread across all character delays. Defaults to `2`.
    public init(
        _ text: String,
        toggle: Bool,
        animation: Animation = .easeInOut,
        targetFontSize: CGFloat = 40,
        minimumFontSize: CGFloat = 30,
        targetFontWeight: Font.Weight = .semibold,
        minimumFontWeight: Font.Weight = .ultraLight,
        targetFontWidth: Font.Width = .expanded,
        minimumFontWidth: Font.Width = .compressed,
        delayBetweenSwitch: Double = 3,
        delayBetweenCharacter: Double = 2
    ) {
        self.text = text
        self.toggle = toggle
        self.animation = animation
        self.targetFontSize = targetFontSize
        self.minimumFontSize = minimumFontSize
        self.targetFontWeight = targetFontWeight
        self.minimumFontWeight = minimumFontWeight
        self.targetFontWidth = targetFontWidth
        self.minimumFontWidth = minimumFontWidth
        self.delayBetweenSwitch = delayBetweenSwitch
        self.delayBetweenCharacter = delayBetweenCharacter
        _fontSettings = StateObject(wrappedValue: FontSettings(
            text: text,
            targetFontSize: targetFontSize,
            targetFontWeight: targetFontWeight,
            targetFontWidth: targetFontWidth
        ))
    }

    public var body: some View {
        VStack {
            Text(finalText)
                .geometryGroup()
        }
        .onChange(of: toggle) {
            toggleWholeAnimation()
        }
    }

    private var finalText: AttributedString {
        var finalResult = AttributedString(stringLiteral: "")
        for (item, index) in characterIndices(text: text) {
            var result = AttributedString(item)
            result.font = .system(size: fontSettings.fontSizes[index])
                .width(fontSettings.fontWidths[index])
                .weight(fontSettings.fontWeights[index])
            finalResult += result
        }
        return finalResult
    }

    private func characterIndices(text: String) -> [(character: String, index: Int)] {
        text.enumerated().map { (String($1), $0) }
    }

    private func toggleWholeAnimation() {
        Task {
            toggleAnimation()
            try? await Task.sleep(nanoseconds: 0_100_000_000 * UInt64(delayBetweenSwitch))
            toggleAnimation()
        }
    }

    private func toggleAnimation() {
        Task {
            for index in fontSettings.fontWidths.indices {
                try? await Task.sleep(nanoseconds: 0_100_000_000 * UInt64(delayBetweenCharacter) / UInt64(text.count))
                withAnimation(animation) {
                    fontSettings.fontSizes[index] = fontSettings.fontSizes[index] == minimumFontSize ? targetFontSize : minimumFontSize
                    fontSettings.fontWidths[index] = fontSettings.fontWidths[index] == minimumFontWidth ? targetFontWidth : minimumFontWidth
                    fontSettings.fontWeights[index] = fontSettings.fontWeights[index] == minimumFontWeight ? targetFontWeight : minimumFontWeight
                }
            }
        }
    }
}

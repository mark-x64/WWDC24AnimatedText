import SwiftUI

/// A SwiftUI view that renders text with a character-by-character animated font transition,
/// inspired by the WWDC24 typography animation style.
///
/// Trigger the animation by toggling the `toggle` binding.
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

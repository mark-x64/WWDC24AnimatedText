import SwiftUI
import WWDC24AnimatedText

#if DEBUG
private struct PreviewContainer: View {
    @State private var text = "HELLO WORLD!"
    @State private var animation: Animation = .bouncy
    @State private var targetFontSize: CGFloat = 30
    @State private var minimumFontSize: CGFloat = 30
    @State private var targetFontWeight: Font.Weight = .semibold
    @State private var minimumFontWeight: Font.Weight = .ultraLight
    @State private var targetFontWidth: Font.Width = .expanded
    @State private var minimumFontWidth: Font.Width = .compressed
    @State private var delayBetweenSwitch: Double = 3
    @State private var delayBetweenCharacter: Double = 2
    @State private var toggle = true

    var body: some View {
        ZStack {
            WWDC24AnimatedTextView(
                text,
                toggle: toggle,
                animation: animation,
                targetFontSize: targetFontSize,
                minimumFontSize: minimumFontSize,
                targetFontWeight: targetFontWeight,
                minimumFontWeight: minimumFontWeight,
                targetFontWidth: targetFontWidth,
                minimumFontWidth: minimumFontWidth,
                delayBetweenSwitch: delayBetweenSwitch,
                delayBetweenCharacter: delayBetweenCharacter
            )

            VStack {
                Spacer()
                Button("Toggle") { toggle.toggle() }
                    .buttonStyle(.bordered)
            }
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)

        List {
            VStack(alignment: .leading) {
                Label("Target Font Size: \(targetFontSize.formatted())", systemImage: "textformat.size.larger")
                Slider(value: $targetFontSize, in: 30...60, step: 5)
            }

            VStack(alignment: .leading) {
                Label("Minimum Font Size: \(minimumFontSize.formatted())", systemImage: "textformat.size.smaller")
                Slider(value: $minimumFontSize, in: 0...60, step: 5)
            }

            HStack {
                Label("Animation", systemImage: "cursorarrow.motionlines")
                Spacer()
                Picker("Animation", selection: $animation) {
                    Text("None").tag(Animation.linear(duration: 0))
                    Text("Linear").tag(Animation.linear)
                    Text("Ease-In").tag(Animation.easeIn)
                    Text("Ease-Out").tag(Animation.easeOut)
                    Text("Ease-In-Out").tag(Animation.easeInOut)
                    Text("Bouncy").tag(Animation.bouncy)
                    Text("Snappy").tag(Animation.snappy)
                    Text("Smooth").tag(Animation.smooth)
                    Text("Spring").tag(Animation.spring)
                    Text("Interactive Spring").tag(Animation.interactiveSpring)
                    Text("Interpolating Spring").tag(Animation.interpolatingSpring)
                }
                .labelsHidden()
            }

            HStack {
                Label("Target Font Weight", systemImage: "circle.fill")
                Spacer()
                Picker("Target Font Weight", selection: $targetFontWeight) {
                    Text("Heavy").tag(Font.Weight.heavy)
                    Text("Bold").tag(Font.Weight.bold)
                    Text("Semibold").tag(Font.Weight.semibold)
                    Text("Medium").tag(Font.Weight.medium)
                    Text("Regular").tag(Font.Weight.regular)
                    Text("Thin").tag(Font.Weight.thin)
                    Text("Ultralight").tag(Font.Weight.ultraLight)
                }
                .labelsHidden()
            }

            HStack {
                Label("Minimum Font Weight", systemImage: "circle")
                Spacer()
                Picker("Minimum Font Weight", selection: $minimumFontWeight) {
                    Text("Heavy").tag(Font.Weight.heavy)
                    Text("Bold").tag(Font.Weight.bold)
                    Text("Semibold").tag(Font.Weight.semibold)
                    Text("Medium").tag(Font.Weight.medium)
                    Text("Regular").tag(Font.Weight.regular)
                    Text("Thin").tag(Font.Weight.thin)
                    Text("Ultralight").tag(Font.Weight.ultraLight)
                }
                .labelsHidden()
            }

            HStack {
                Label("Target Font Width", systemImage: "rectangle.portrait.arrowtriangle.2.outward")
                Spacer()
                Picker("Target Font Width", selection: $targetFontWidth) {
                    Text("Expanded").tag(Font.Width.expanded)
                    Text("Standard").tag(Font.Width.standard)
                    Text("Condensed").tag(Font.Width.condensed)
                    Text("Compressed").tag(Font.Width.compressed)
                }
                .labelsHidden()
            }

            HStack {
                Label("Minimum Font Width", systemImage: "rectangle.portrait.arrowtriangle.2.inward")
                Spacer()
                Picker("Minimum Font Width", selection: $minimumFontWidth) {
                    Text("Expanded").tag(Font.Width.expanded)
                    Text("Standard").tag(Font.Width.standard)
                    Text("Condensed").tag(Font.Width.condensed)
                    Text("Compressed").tag(Font.Width.compressed)
                }
                .labelsHidden()
            }

            HStack {
                Label("Delay Between Switch: \(delayBetweenSwitch.formatted())", systemImage: "timer")
                Slider(value: $delayBetweenSwitch, in: 1...5, step: 1)
            }

            HStack {
                Label("Delay Between Character: \(delayBetweenCharacter.formatted())", systemImage: "timer")
                Slider(value: $delayBetweenCharacter, in: 1...5, step: 1)
            }
        }
    }
}

#Preview("WWDC24AnimatedText") {
    PreviewContainer()
}
#endif

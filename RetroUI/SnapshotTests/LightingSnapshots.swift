import SwiftUI
import Testing
import RetroEffects
import RetroTheme
import RetroStyles

@MainActor
struct LightingSnapshots {
    @Test func `materials respond to opposite light directions`() {
        assertRetroSnapshot(
            HStack {
                ForEach([-0.45, 0.45], id: \.self) { x in
                    VStack {
                        Color.gray.retroReflection(.brushedMetal)
                        Color.black.retroReflection(.glass)
                        RetroSliderThumb(size: 48)
                        Text("Gloss").padding().background(Color.blue).retroGloss()
                    }
                    .retroLightSource(RetroLightSource(tilt: CGPoint(x: x, y: 0)))
                }
            }.padding(), width: 320, height: 280
        )
    }
}

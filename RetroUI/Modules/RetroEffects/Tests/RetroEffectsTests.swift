import Testing
import UIKit
@testable import RetroEffects

@Suite("RetroEffects")
struct RetroEffectsTests {
    @Test
    func `noise is deterministic for the same seed`() {
        #expect(
            pixelData(of: RetroNoise.noiseImage(seed: 6, size: 8))
                == pixelData(of: RetroNoise.noiseImage(seed: 6, size: 8))
        )
    }

    @Test
    func `noise varies across seeds`() {
        #expect(
            pixelData(of: RetroNoise.noiseImage(seed: 6, size: 8))
                != pixelData(of: RetroNoise.noiseImage(seed: 7, size: 8))
        )
    }

    @Test
    func `noise image has the requested size`() {
        let image = RetroNoise.noiseImage(seed: 6, size: 32)
        #expect(image.size == CGSize(width: 32, height: 32))
    }

    @Test
    func `tiled noise follows the seed token`() {
        #expect(
            pixelData(of: RetroNoise.tiledNoiseImage(seed: 6))
                == pixelData(of: RetroNoise.tiledNoiseImage(seed: 6))
        )
        #expect(
            pixelData(of: RetroNoise.tiledNoiseImage(seed: 6))
                != pixelData(of: RetroNoise.tiledNoiseImage(seed: 7))
        )
    }

    @Test
    func `brushed metal disc is deterministic and seed-sensitive`() {
        // Use the uncached generator: `disc()` returns the same cached object,
        // which would make the equality check vacuous.
        #expect(
            pixelData(of: RetroBrushedMetal.discImage(seed: 6, pixels: 64))
                == pixelData(of: RetroBrushedMetal.discImage(seed: 6, pixels: 64))
        )
        #expect(
            pixelData(of: RetroBrushedMetal.discImage(seed: 6, pixels: 64))
                != pixelData(of: RetroBrushedMetal.discImage(seed: 7, pixels: 64))
        )
    }

    @Test
    func `brushed metal disc has the requested size`() {
        let disc = RetroBrushedMetal.disc(seed: 6, pixels: 96)
        #expect(disc.size == CGSize(width: 96, height: 96))
    }

    private func pixelData(of image: UIImage) -> [UInt8] {
        let cgImage = image.cgImage!
        let width = cgImage.width
        let height = cgImage.height
        var data = [UInt8](repeating: 0, count: width * height * 4)
        let context = CGContext(
            data: &data,
            width: width,
            height: height,
            bitsPerComponent: 8,
            bytesPerRow: width * 4,
            space: CGColorSpaceCreateDeviceRGB(),
            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue
        )!
        context.draw(cgImage, in: CGRect(x: 0, y: 0, width: width, height: height))
        return data
    }
}

@Test func `specular highlights move with the source and stay bounded`() {
    let left = RetroHighlight(.brushedMetal, tilt: CGPoint(x: -1, y: 0))
    let right = RetroHighlight(.brushedMetal, tilt: CGPoint(x: 1, y: 0))
    #expect(left.center.x < right.center.x)
    #expect(left.center.y == right.center.y)
    let invalid = RetroHighlight(.glass, tilt: CGPoint(x: CGFloat.nan, y: CGFloat.infinity))
    #expect(invalid.center == RetroHighlight(.glass, tilt: .zero).center)
    #expect(invalid.peak < RetroHighlight(.glass, tilt: CGPoint(x: 1, y: 0)).peak)
}

@Test func `small hand movements sweep the lathe and shift the gloss ridge`() {
    let a = CGPoint(x: -0.3, y: 0.15)
    let b = CGPoint(x: 0.3, y: -0.15)
    let turn = RetroHighlight(.turnedMetal, tilt: b).rotation.degrees - RetroHighlight(.turnedMetal, tilt: a).rotation.degrees
    #expect(turn > 45)
    let left = RetroHighlight(.gloss, tilt: a)
    let right = RetroHighlight(.gloss, tilt: b)
    #expect(right.center.x - left.center.x > 0.3)
    #expect(right.center.y < left.center.y)
    #expect(left.peak > 0.30 && right.peak < 0.53)
}

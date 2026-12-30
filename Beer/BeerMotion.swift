import SwiftUI
import CoreMotion
import UIKit

@MainActor final class BeerMotion: ObservableObject {
    @Published private(set) var pitch = 0.0
    @Published private(set) var level = 1.0
    @Published private(set) var isDrinking = false
    private let manager = CMMotionManager()
    private var lastUpdate = Date()
    private var wasEmpty = false
    private var wasRefilling = false

    func start() {
        guard manager.isDeviceMotionAvailable, !manager.isDeviceMotionActive else { return }
        manager.deviceMotionUpdateInterval = 1.0 / 60.0
        lastUpdate = Date()
        manager.startDeviceMotionUpdates(to: .main) { [weak self] data, _ in
            guard let self, let data else { return }
            Task { @MainActor in
                let now = Date()
                let dt = now.timeIntervalSince(self.lastUpdate)
                self.lastUpdate = now
                let angle = data.attitude.pitch
                self.pitch = angle
                self.isDrinking = angle > 0.48 && self.level > 0
                self.level = BeerPhysics.nextLevel(current: self.level, pitch: angle, deltaTime: dt)
                if self.level <= 0.001 && !self.wasEmpty {
                    self.wasEmpty = true
                    UIImpactFeedbackGenerator(style: .heavy).impactOccurred()
                } else if self.level > 0.001 { self.wasEmpty = false }
                if angle < -0.55 && self.level < 1 {
                    self.level = BeerPhysics.refilledLevel(current: self.level)
                    if !self.wasRefilling { UIImpactFeedbackGenerator(style: .soft).impactOccurred() }
                    self.wasRefilling = true
                } else { self.wasRefilling = false }
            }
        }
    }
    func reset() {
        withAnimation(.spring(response: 0.55, dampingFraction: 0.72)) { level = 1 }
        wasEmpty = false
    }
    func stop() { manager.stopDeviceMotionUpdates() }
}

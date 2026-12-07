import Foundation

@MainActor
final class SettingsModel: ObservableObject {
    @Published private(set) var colorSpaceRaw: String = RenderColorSpace.rec709Legal.rawValue

    var colorSpace: RenderColorSpace {
        get { RenderColorSpace(rawValue: colorSpaceRaw) ?? .rec709Legal }
        set {
            guard newValue.isSelectable else { return }
            colorSpaceRaw = newValue.rawValue
        }
    }
}

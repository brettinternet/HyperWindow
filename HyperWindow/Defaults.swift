import Foundation


enum DefaultsKeys: String {
    case firstLaunched
    case moveModifiers
    case resizeModifiers
    case resizeFromNearestCorner
    case showMenuIcon
    case launchAtLogin
    case focusWindowOnManipulation
    case requireDragToActivate
}


let DefaultPreferences = [
    DefaultsKeys.moveModifiers.rawValue: Modifiers<Move>.defaultValue,
    DefaultsKeys.resizeModifiers.rawValue: Modifiers<Resize>.defaultValue,
    DefaultsKeys.showMenuIcon.rawValue: true,
    DefaultsKeys.launchAtLogin.rawValue: false,
    DefaultsKeys.requireDragToActivate.rawValue: false,
    DefaultsKeys.focusWindowOnManipulation.rawValue: false
]


func registerDefaultPreferences(in defaults: UserDefaults = Current.defaults()) {
    defaults.register(defaults: DefaultPreferences)
}

func toggleDefaultBool(for key: DefaultsKeys, defaults: UserDefaults = Current.defaults()) -> Bool {
    let updatedValue = !defaults.bool(forKey: key.rawValue)
    defaults.set(updatedValue, forKey: key.rawValue)
    return updatedValue
}


protocol Defaultable {
    init?(forKey: DefaultsKeys, defaults: UserDefaults)
    func save(forKey: DefaultsKeys, defaults: UserDefaults) throws
}

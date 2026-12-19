import SwiftUI
#if os(iOS)
import UIKit
#endif

/// §3 补的定义：SwiftUI 没有内置的 EnvironmentValues.safeAreaInsets，
/// 这里用 keyWindow 的真实 inset 做默认值；宿主以后想实时注入也可以覆盖它。
struct SafeAreaInsetsKey: EnvironmentKey {
    static var defaultValue: EdgeInsets {
        #if os(iOS)
        if let window = UIApplication.shared.connectedScenes
            .compactMap({ ($0 as? UIWindowScene)?.keyWindow }).first {
            let insets = window.safeAreaInsets
            return EdgeInsets(top: insets.top, leading: insets.left, bottom: insets.bottom, trailing: insets.right)
        }
        #endif
        return EdgeInsets()
    }
}

public extension EnvironmentValues {
    var safeAreaInsets: EdgeInsets {
        get { self[SafeAreaInsetsKey.self] }
        set { self[SafeAreaInsetsKey.self] = newValue }
    }
}

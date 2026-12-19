#if os(iOS)
    import SwiftUI
    import UIKit

    /// UIMenu's title supplies the native explanatory header that SwiftUI's single Section omits.
    struct NativeModelPicker: UIViewRepresentable {
        let selectedID: String
        /// 宿主提供的模型列表；默认内置 demo 列表。宿主传空数组时同样回落到 demo 列表。
        let models: [SettingsModelOption]
        let onSelect: (String) -> Void
        init(
            selectedID: String, models: [SettingsModelOption] = SettingsPreferenceOptions.models,
            onSelect: @escaping (String) -> Void
        ) {
            self.selectedID = selectedID
            self.models = models.isEmpty ? SettingsPreferenceOptions.models : models
            self.onSelect = onSelect
        }
        func makeUIView(context: Context) -> UIButton {
            let button = UIButton(type: .system)
            button.showsMenuAsPrimaryAction = true
            button.preferredMenuElementOrder = .fixed
            button.accessibilityIdentifier = "settings.model"
            return button
        }
        func updateUIView(_ button: UIButton, context: Context) {
            // 标题优先在传入的列表里找，其次内置列表，最后回落到 id 本身。
            // 选中态按 id 或 title 匹配：宿主的 state.model 存显示名时也能打上勾。
            let title = models.first { $0.id == selectedID }?.title
                ?? models.first { $0.title == selectedID }?.title
                ?? SettingsPreferenceOptions.modelTitle(for: selectedID)
            button.accessibilityLabel = "Model, " + title
            button.menu = UIMenu(
                title: "Choose the model version\nused in Chat mode",
                children: models.map { option in
                    UIAction(
                        title: option.title,
                        state: (option.id == selectedID || option.title == selectedID) ? .on : .off
                    ) { _ in
                        onSelect(option.id)
                    }
                })
        }
    }
#endif

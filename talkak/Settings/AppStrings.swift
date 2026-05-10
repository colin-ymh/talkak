import Foundation

struct AppStrings {
    let language: AppLanguage

    var typingSounds: String {
        text(en: "Typing sounds", ko: "타이핑 사운드", ja: "タイピング音", zh: "打字音效")
    }

    var volume: String {
        text(en: "Volume", ko: "볼륨", ja: "音量", zh: "音量")
    }

    var profile: String {
        text(en: "Sound", ko: "사운드", ja: "サウンド", zh: "声音")
    }

    var selected: String {
        text(en: "Selected", ko: "선택됨", ja: "選択中", zh: "已选择")
    }

    var settings: String {
        text(en: "Setting", ko: "설정", ja: "設定", zh: "设置")
    }

    var quit: String {
        text(en: "Quit", ko: "종료", ja: "終了", zh: "退出")
    }

    var general: String {
        text(en: "General", ko: "일반", ja: "一般", zh: "通用")
    }

    var sound: String {
        text(en: "Sound", ko: "사운드", ja: "サウンド", zh: "声音")
    }

    var privacy: String {
        text(en: "Privacy", ko: "개인정보", ja: "プライバシー", zh: "隐私")
    }

    var languageLabel: String {
        text(en: "Language", ko: "언어", ja: "言語", zh: "语言")
    }

    var enableTypingSounds: String {
        text(en: "Enable typing sounds", ko: "타이핑 사운드 켜기", ja: "タイピング音を有効にする", zh: "启用打字音效")
    }

    var soundProfile: String {
        text(en: "Sound", ko: "사운드", ja: "サウンド", zh: "声音")
    }

    var testSound: String {
        text(en: "Test Sound", ko: "사운드 테스트", ja: "サウンドをテスト", zh: "测试声音")
    }

    var useSelectedSound: String {
        text(en: "Use selected sound", ko: "선택한 사운드 사용", ja: "選択中のサウンドを使用", zh: "使用所选声音")
    }

    var enterSound: String {
        text(en: "Enter sound", ko: "Enter 사운드", ja: "Enter サウンド", zh: "Enter 声音")
    }

    var accessibility: String {
        text(en: "Accessibility", ko: "손쉬운 사용", ja: "アクセシビリティ", zh: "辅助功能")
    }

    var granted: String {
        text(en: "Granted", ko: "허용됨", ja: "許可済み", zh: "已授予")
    }

    var required: String {
        text(en: "Required", ko: "필요함", ja: "必要", zh: "需要")
    }

    var refreshPermissionStatus: String {
        text(en: "Refresh Permission Status", ko: "권한 상태 새로고침", ja: "権限状態を更新", zh: "刷新权限状态")
    }

    var permissionTitle: String {
        text(en: "Accessibility Permission Required", ko: "손쉬운 사용 권한 필요", ja: "アクセシビリティ権限が必要", zh: "需要辅助功能权限")
    }

    var permissionRequired: String {
        text(en: "Accessibility permission is required to detect key press events.", ko: "키 입력 이벤트를 감지하려면 손쉬운 사용 권한이 필요합니다.", ja: "キー入力イベントを検出するにはアクセシビリティ権限が必要です。", zh: "需要辅助功能权限才能检测按键事件。")
    }

    var typedContentNotStored: String {
        text(en: "Typed content is not stored.", ko: "입력한 내용은 저장되지 않습니다.", ja: "入力内容は保存されません。", zh: "输入内容不会被存储。")
    }

    var typedContentNotTransmitted: String {
        text(en: "Typed content is not transmitted.", ko: "입력한 내용은 전송되지 않습니다.", ja: "入力内容は送信されません。", zh: "输入内容不会被传输。")
    }

    var worksLocally: String {
        text(en: "The app works locally on the Mac.", ko: "앱은 이 Mac에서 로컬로만 동작합니다.", ja: "このアプリはMac上でローカルに動作します。", zh: "本应用仅在这台 Mac 本地运行。")
    }

    var openAccessibilitySettings: String {
        text(en: "Open Accessibility Settings", ko: "손쉬운 사용 설정 열기", ja: "アクセシビリティ設定を開く", zh: "打开辅助功能设置")
    }

    var privacySummary: String {
        text(
            en: "Accessibility permission is used only to detect key press events. Typed content is not stored or transmitted. talkak works locally on this Mac.",
            ko: "손쉬운 사용 권한은 키 입력 이벤트 감지에만 사용됩니다. 입력한 내용은 저장되거나 전송되지 않으며, talkak은 이 Mac에서 로컬로만 동작합니다.",
            ja: "アクセシビリティ権限はキー入力イベントの検出にのみ使用されます。入力内容は保存または送信されず、talkakはこのMac上でローカルに動作します。",
            zh: "辅助功能权限仅用于检测按键事件。输入内容不会被存储或传输，talkak 仅在这台 Mac 本地运行。"
        )
    }

    private func text(en: String, ko: String, ja: String, zh: String) -> String {
        switch language {
        case .english:
            return en
        case .korean:
            return ko
        case .japanese:
            return ja
        case .chinese:
            return zh
        }
    }
}

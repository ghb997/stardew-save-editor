import SwiftUI

struct CharacterEditorView: View {
    @Bindable var session: SaveSession

    var body: some View {
        Group {
            GameForm {
                if !session.metadata.warnings.isEmpty {
                    Section("注意") {
                        ForEach(session.metadata.warnings, id: \.self) { warning in
                            GameLabel(warning, systemImage: "exclamationmark.triangle.fill")
                                .font(.footnote)
                                .foregroundStyle(AppTheme.trackerWarning)
                        }
                    }
                }

                Section {
                    LabeledContent(
                        "存档角色",
                        value: session.originalDraft.playerName.isEmpty ? "未命名农夫" : session.originalDraft.playerName
                    )
                    LabeledContent(
                        "存档农场",
                        value: session.originalDraft.farmName.isEmpty
                            ? session.source.farmIdentifier
                            : session.originalDraft.farmName
                    )
                    LabeledContent("游戏版本", value: session.metadata.gameVersion)
                } header: {
                    GameLabel("当前游戏存档", systemImage: "person.crop.circle.fill")
                } footer: {
                    Text("先修改草稿，检查全部变化后再保存到存档。")
                }

                Section {
                    DraftTextField("玩家名称", session: session, text: $session.draft.playerName)
                        .submitLabel(.done)
                        .onSubmit { KeyboardReturnAction.dismiss() }
                    DraftTextField("农场名称", session: session, text: $session.draft.farmName)
                        .submitLabel(.done)
                        .onSubmit { KeyboardReturnAction.dismiss() }
                    DraftTextField("最喜欢的东西", session: session, text: $session.draft.favoriteThing)
                        .accessibilityIdentifier("character.favorite")
                        .submitLabel(.done)
                        .onSubmit { KeyboardReturnAction.dismiss() }
                } header: {
                    GameLabel("身份", systemImage: "person.crop.circle.fill")
                }

                Section {
                    LabeledContent("金钱") {
                        DraftTextField("0", session: session, value: $session.draft.money)
                            .accessibilityIdentifier("character.money")
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                    }
                    LabeledContent("最大生命") {
                        DraftTextField("100", session: session, value: $session.draft.maxHealth)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                    }
                    LabeledContent("最大体力") {
                        DraftTextField("270", session: session, value: $session.draft.maxStamina)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                    }
                } header: {
                    GameAssetLabel("数值", assetName: "GameUIGoldBar", iconSize: 24)
                } footer: {
                    Text("安全范围：金钱 0…2147483647，生命 1…999，体力 1…9999。")
                }

                Section {
                    Stepper("第 \(session.draft.year) 年", value: $session.draft.year, in: 1...99)
                    Picker("季节", selection: $session.draft.season) {
                        ForEach(Season.allCases) { season in
                            Text(season.displayName).tag(season)
                        }
                    }
                    Stepper("第 \(session.draft.day) 日", value: $session.draft.day, in: 1...28)
                } header: {
                    GameAssetLabel("游戏日期", assetName: "GameUICropPlanner", iconSize: 24)
                } footer: {
                    Text("只修改日期字段，不自动结算作物、任务或剧情。进游戏后建议立即睡觉保存一次。")
                }

            }
            .navigationTitle("角色与农场")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

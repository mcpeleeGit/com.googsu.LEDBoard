//
//  ContentView.swift
//  LEDBoard
//
//  Created by dongha lee on 1/30/26.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("ledMessage") private var message: String = ""
    @AppStorage("ledColorRaw") private var ledColorRaw: Int = LEDColor.green.rawValue
    @State private var isShowingSettings = false
    @State private var editMessage: String = ""

    private var ledColor: LEDColor {
        LEDColor(rawValue: ledColorRaw) ?? .green
    }

    var body: some View {
        ZStack(alignment: .topTrailing) {
            LEDBoardDisplayView(message: message, ledColor: ledColor)
                .ignoresSafeArea()

            // 설정 버튼: 탭하면 설정 시트 표시
            Button {
                editMessage = message
                isShowingSettings = true
            } label: {
                Image(systemName: "gearshape.fill")
                    .font(.title2)
                    .foregroundColor(.white.opacity(0.7))
                    .padding(16)
            }
            .padding(.top, 8)
        }
        .onAppear {
            // 전광판 사용 중 화면 꺼짐 방지
            UIApplication.shared.isIdleTimerDisabled = true
        }
        .onDisappear {
            UIApplication.shared.isIdleTimerDisabled = false
        }
        .sheet(isPresented: $isShowingSettings) {
            SettingsSheet(
                message: $editMessage,
                ledColorRaw: $ledColorRaw,
                onSave: {
                    message = editMessage
                    isShowingSettings = false
                },
                onCancel: {
                    isShowingSettings = false
                }
            )
        }
    }
}

// MARK: - 설정 시트 (메시지 입력, 색상 선택)
struct SettingsSheet: View {
    @Binding var message: String
    @Binding var ledColorRaw: Int
    let onSave: () -> Void
    let onCancel: () -> Void

    @FocusState private var isMessageFocused: Bool

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("표시할 메시지를 입력하세요", text: $message, axis: .vertical)
                        .lineLimit(3...8)
                        .focused($isMessageFocused)
                        .font(.body)
                } header: {
                    Text("메시지")
                } footer: {
                    Text("입력한 내용이 전광판에 크게 표시됩니다. 멀리서도 잘 보이도록 짧고 굵게 쓰면 좋습니다.")
                }

                Section("전광판 색상") {
                    Picker("색상", selection: $ledColorRaw) {
                        ForEach(LEDColor.allCases, id: \.rawValue) { color in
                            HStack {
                                Circle()
                                    .fill(color.displayColor)
                                    .frame(width: 24, height: 24)
                                Text(color.name)
                            }
                            .tag(color.rawValue)
                        }
                    }
                    .pickerStyle(.inline)
                }
            }
            .navigationTitle("LED 전광판 설정")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("취소") { onCancel() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("저장") { onSave() }
                        .fontWeight(.semibold)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}

#Preview {
    ContentView()
}

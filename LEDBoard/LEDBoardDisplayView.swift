//
//  LEDBoardDisplayView.swift
//  LEDBoard
//
//  Created by dongha lee on 1/30/26.
//

import SwiftUI

/// 전광판 스타일 색상
enum LEDColor: Int, CaseIterable {
    case green = 0
    case red = 1
    case yellow = 2
    case white = 3
    case cyan = 4

    var displayColor: Color {
        switch self {
        case .green: return Color(red: 0.2, green: 1, blue: 0.2)
        case .red: return Color(red: 1, green: 0.2, blue: 0.2)
        case .yellow: return Color(red: 1, green: 0.95, blue: 0.3)
        case .white: return Color.white
        case .cyan: return Color(red: 0.2, green: 0.95, blue: 1)
        }
    }

    var name: String {
        switch self {
        case .green: return "녹색"
        case .red: return "빨간색"
        case .yellow: return "노란색"
        case .white: return "흰색"
        case .cyan: return "시안"
        }
    }
}

struct LEDBoardDisplayView: View {
    let message: String
    let ledColor: LEDColor
    var placeholder: String { "메시지를 입력하세요" }

    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.black
                    .ignoresSafeArea()

                if message.isEmpty {
                    Text(placeholder)
                        .font(.system(size: fontSize(for: geo), weight: .bold, design: .rounded))
                        .foregroundColor(ledColor.displayColor.opacity(0.4))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 24)
                } else {
                    Text(message)
                        .font(.system(size: fontSize(for: geo), weight: .bold, design: .rounded))
                        .foregroundColor(ledColor.displayColor)
                        .multilineTextAlignment(.center)
                        .lineLimit(nil)
                        .minimumScaleFactor(0.5)
                        .padding(.horizontal, 24)
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
        .statusBar(hidden: true)
    }

    /// 화면 크기에 맞춰 멀리서도 보이도록 큰 폰트 크기 계산
    private func fontSize(for geometry: GeometryProxy) -> CGFloat {
        let minSide = min(geometry.size.width, geometry.size.height)
        let base: CGFloat = 96
        let scale = min(minSide / 150, 5.0)
        return base * scale
    }
}

#Preview {
    LEDBoardDisplayView(message: "HELLO", ledColor: .green)
}

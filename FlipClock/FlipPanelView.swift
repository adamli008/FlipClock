//
//  FlipPanelView.swift
//  FlipClock
//
//  Created by adam li on 2025/12/10.
//

import SwiftUI

/**
 * 翻页时钟面板视图
 * 显示数字的上半部分或下半部分
 */
struct FlipPanelView: View {
    /// 要显示的数字
    let digit: Int
    
    /// 是否为上半部分
    let isTop: Bool
    
    /// 面板高度
    let height: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // 背景卡片
                RoundedRectangle(cornerRadius: 10)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(red: 0.20, green: 0.20, blue: 0.24),
                                Color(red: 0.15, green: 0.15, blue: 0.18)
                            ]),
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.white.opacity(0.08),
                                        Color.clear
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 0.5
                            )
                    )
                    .shadow(color: Color.black.opacity(0.5), radius: 8, x: 0, y: 4)
                    .shadow(color: Color.black.opacity(0.3), radius: 3, x: 0, y: 1.5)
                
                // 完整数字视图 - 高度为两个面板的总高度
                // 上半部分面板：显示数字的上半部分（数字容器的上半部分）
                // 下半部分面板：显示数字的下半部分（数字容器的下半部分）
                ZStack {
                    Text("\(digit)")
                        .font(.system(size: height * 0.85, weight: .bold, design: .rounded))
                        .foregroundColor(Color(white: 0.85)) // 浅灰色数字
                        .shadow(color: Color.black.opacity(0.2), radius: 1, x: 0, y: 0.5)
                }
                .frame(width: geometry.size.width, height: height * 2)
                .offset(y: isTop ? 0 : -height) // 上半部分：从顶部开始显示；下半部分：向上偏移一个面板高度
                .clipped()
            }
        }
        .frame(height: height)
        .clipped()
    }
}


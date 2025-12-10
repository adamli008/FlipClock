//
//  ContentView.swift
//  FlipClock
//
//  Created by adam li on 2025/12/10.
//

import SwiftUI

/**
 * 主内容视图
 * 显示完整的翻页时钟界面
 */
struct ContentView: View {
    @StateObject private var viewModel = ClockViewModel()
    
    /// 数字面板高度
    private let digitHeight: CGFloat = 100
    
    var body: some View {
        ZStack {
            // 背景
            Color(red: 0.05, green: 0.05, blue: 0.08)
                .ignoresSafeArea()
            
            HStack(spacing: 16) {
                // 小时十位
                FlipDigitView(
                    digit: viewModel.hourTens,
                    height: digitHeight
                )
                
                // 小时个位
                FlipDigitView(
                    digit: viewModel.hourOnes,
                    height: digitHeight
                )
                
                // 冒号分隔符
                ColonView(height: digitHeight)
                
                // 分钟十位
                FlipDigitView(
                    digit: viewModel.minuteTens,
                    height: digitHeight
                )
                
                // 分钟个位
                FlipDigitView(
                    digit: viewModel.minuteOnes,
                    height: digitHeight
                )
                
                // 冒号分隔符
                ColonView(height: digitHeight)
                
                // 秒数十位
                FlipDigitView(
                    digit: viewModel.secondTens,
                    height: digitHeight
                )
                
                // 秒数个位
                FlipDigitView(
                    digit: viewModel.secondOnes,
                    height: digitHeight
                )
            }
            .padding(40)
        }
    }
}

/**
 * 冒号分隔符视图
 */
struct ColonView: View {
    let height: CGFloat
    
    var body: some View {
        VStack(spacing: height * 0.3) {
            Circle()
                .fill(Color.white.opacity(0.7))
                .frame(width: height * 0.15, height: height * 0.15)
            
            Circle()
                .fill(Color.white.opacity(0.7))
                .frame(width: height * 0.15, height: height * 0.15)
        }
        .frame(height: height * 2)
    }
}

#Preview {
    ContentView()
}


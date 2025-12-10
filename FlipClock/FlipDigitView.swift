//
//  FlipDigitView.swift
//  FlipClock
//
//  Created by adam li on 2025/12/10.
//

import SwiftUI

/**
 * 单个数字的翻页视图
 * 组合静态面板和动画视图
 */
struct FlipDigitView: View {
    /// 当前数字值
    let digit: Int
    
    /// 面板高度
    let height: CGFloat
    
    /// 动画状态
    @State private var isAnimating: Bool = false
    @State private var previousDigit: Int = 0
    
    var body: some View {
        ZStack {
            if isAnimating {
                // 显示动画视图
                FlipAnimationView(
                    oldDigit: previousDigit,
                    newDigit: digit,
                    height: height,
                    isAnimating: $isAnimating
                )
                .onChange(of: isAnimating) { animating in
                    // 动画完成后更新 previousDigit
                    if !animating {
                        previousDigit = digit
                    }
                }
            } else {
                // 显示静态面板
                ZStack {
                    VStack(spacing: 0) {
                        // 上半部分
                        FlipPanelView(digit: digit, isTop: true, height: height)
                        
                        // 下半部分
                        FlipPanelView(digit: digit, isTop: false, height: height)
                    }
                    
                    // 中间分割线 - 横跨整个数字卡片
                    Rectangle()
                        .fill(Color(white: 0.6).opacity(0.8)) // 浅灰色分割线
                        .frame(height: 1)
                        .offset(y: 0) // 位于两个面板中间
                }
            }
        }
        .frame(height: height * 2)
        .onChange(of: digit) { newDigit in
            // 直接检测数字变化，如果数字改变且不在动画中，触发动画
            if newDigit != previousDigit && !isAnimating {
                triggerAnimation()
            }
        }
        .onAppear {
            previousDigit = digit
        }
    }
    
    /**
     * 触发翻转动画
     */
    private func triggerAnimation() {
        // previousDigit 此时还是旧值，digit 已经是新值
        // 直接触发动画，动画完成后再更新 previousDigit
        isAnimating = true
    }
}


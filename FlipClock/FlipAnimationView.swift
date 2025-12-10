//
//  FlipAnimationView.swift
//  FlipClock
//
//  Created by adam li on 2025/12/10.
//

import SwiftUI

/**
 * 翻转动画视图
 * 实现下半部分向上翻转的 3D 动画效果
 */
struct FlipAnimationView: View {
    /// 旧数字（正在翻转的）
    let oldDigit: Int
    
    /// 新数字（翻转后显示的）
    let newDigit: Int
    
    /// 面板高度
    let height: CGFloat
    
    /// 动画进度（0.0 到 1.0）
    @State private var animationProgress: Double = 0.0
    
    /// 是否正在动画
    @Binding var isAnimating: Bool
    
    var body: some View {
        ZStack {
            // 新数字的上半部分（始终显示）
            FlipPanelView(digit: newDigit, isTop: true, height: height)
                .offset(y: -height * 0.5)
            
            // 新数字的下半部分（翻转完成后显示）
            FlipPanelView(digit: newDigit, isTop: false, height: height)
                .offset(y: height * 0.5)
                .opacity(animationProgress > 0.5 ? 1.0 : 0.0)
            
            // 旧数字的下半部分（正在向上翻转）
            // 围绕顶部边缘旋转：先移动到旋转中心，旋转，再移回
            FlipPanelView(digit: oldDigit, isTop: false, height: height)
                .offset(y: height * 0.5)
                .offset(y: -height) // 移动到旋转中心（顶部边缘）
                .rotation3DEffect(
                    .degrees(-animationProgress * 180), // 负值表示向上翻转
                    axis: (x: 1, y: 0, z: 0),
                    perspective: 0.3
                )
                .offset(y: height) // 移回原位置
                .opacity(animationProgress < 0.5 ? 1.0 : 0.0)
                .shadow(
                    color: Color.black.opacity(max(0.0, 0.6 - animationProgress * 0.4)),
                    radius: max(0, 12 - animationProgress * 8),
                    x: 0,
                    y: max(0, -6 + animationProgress * 6) // 阴影向上移动
                )
            
            // 中间分割线 - 横跨整个数字卡片
            Rectangle()
                .fill(Color(white: 0.6).opacity(0.8)) // 浅灰色分割线
                .frame(height: 1)
                .offset(y: 0) // 位于两个面板中间
        }
        .frame(height: height * 2)
        .clipped()
        .onAppear {
            startAnimation()
        }
    }
    
    /**
     * 启动翻转动画
     */
    private func startAnimation() {
        animationProgress = 0.0
        withAnimation(.easeInOut(duration: 0.2)) {
            animationProgress = 1.0
        }
        
        // 动画完成后重置
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            isAnimating = false
            animationProgress = 0.0
        }
    }
}


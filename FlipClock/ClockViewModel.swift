//
//  ClockViewModel.swift
//  FlipClock
//
//  Created by adam li on 2025/12/10.
//

import Foundation
import Combine
import SwiftUI

/**
 * 时钟视图模型
 * 管理时间更新和数字变化检测
 */
@MainActor
class ClockViewModel: ObservableObject {
    /// 当前时间组件
    @Published var hour: Int = 0
    @Published var minute: Int = 0
    @Published var second: Int = 0
    
    /// 各个数字位的变化标志（用于触发动画）
    @Published var hourTensChanged: Bool = false
    @Published var hourOnesChanged: Bool = false
    @Published var minuteTensChanged: Bool = false
    @Published var minuteOnesChanged: Bool = false
    @Published var secondTensChanged: Bool = false
    @Published var secondOnesChanged: Bool = false
    
    /// 各个数字位的当前值
    @Published var hourTens: Int = 0
    @Published var hourOnes: Int = 0
    @Published var minuteTens: Int = 0
    @Published var minuteOnes: Int = 0
    @Published var secondTens: Int = 0
    @Published var secondOnes: Int = 0
    
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        updateTime()
        startTimer()
    }
    
    /**
     * 启动定时器，每秒更新一次时间
     */
    private func startTimer() {
        Timer.publish(every: 1.0, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                self?.updateTime()
            }
            .store(in: &cancellables)
    }
    
    /**
     * 更新时间并检测数字变化
     */
    private func updateTime() {
        let calendar = Calendar.current
        let components = calendar.dateComponents([.hour, .minute, .second], from: Date())
        
        let newHour = components.hour ?? 0
        let newMinute = components.minute ?? 0
        let newSecond = components.second ?? 0
        
        // 检测小时十位变化
        let newHourTens = newHour / 10
        if newHourTens != hourTens {
            hourTens = newHourTens
            hourTensChanged.toggle()
        }
        
        // 检测小时个位变化
        let newHourOnes = newHour % 10
        if newHourOnes != hourOnes {
            hourOnes = newHourOnes
            hourOnesChanged.toggle()
        }
        
        // 检测分钟十位变化
        let newMinuteTens = newMinute / 10
        if newMinuteTens != minuteTens {
            minuteTens = newMinuteTens
            minuteTensChanged.toggle()
        }
        
        // 检测分钟个位变化
        let newMinuteOnes = newMinute % 10
        if newMinuteOnes != minuteOnes {
            minuteOnes = newMinuteOnes
            minuteOnesChanged.toggle()
        }
        
        // 检测秒数十位变化
        let newSecondTens = newSecond / 10
        if newSecondTens != secondTens {
            secondTens = newSecondTens
            secondTensChanged.toggle()
        }
        
        // 检测秒数个位变化
        let newSecondOnes = newSecond % 10
        if newSecondOnes != secondOnes {
            secondOnes = newSecondOnes
            secondOnesChanged.toggle()
        }
        
        hour = newHour
        minute = newMinute
        second = newSecond
    }
}


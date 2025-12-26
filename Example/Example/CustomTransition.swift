//
//  CustomTransition.swift
//  Example
//
//  Created by Huigyun Jeong on 12/26/25.
//  Copyright (c) Huigyun Jeong. All rights reserved.
//
//  Licensed under the MIT License.
//

import SwiftUI

struct CustomTransition: Transition {
    func body(content: Content, phase: TransitionPhase) -> some View {
        content
            .rotationEffect(rotationAngle(phase: phase))
            .scaleEffect(scale(phase: phase))
            .blur(radius: phase.isIdentity ? 0.0 : 16)
            .opacity(phase.isIdentity ? 1.0 : 0.0)
            .offset(y: offsetY(phase: phase))
    }

    private func rotationAngle(phase: TransitionPhase) -> Angle {
        switch phase {
        case .willAppear:
            return .degrees(-180.0)
        case .identity:
            return .zero
        case .didDisappear:
            return .degrees(180.0)
        }
    }

    private func scale(phase: TransitionPhase) -> CGFloat {
        switch phase {
        case .willAppear:
            return 1.0
        case .identity:
            return 1.0
        case .didDisappear:
            return 2.0
        }
    }

    private func offsetY(phase: TransitionPhase) -> CGFloat {
        switch phase {
        case .willAppear:
            return -16
        case .identity:
            return 0.0
        case .didDisappear:
            return 32.0
        }
    }
}

extension Transition where Self == CustomTransition {
    static var custom: CustomTransition { .init() }
}

//
//  View+Extension.swift
//  TransitionableFullScreenCover
//
//  Created by Huigyun Jeong on 12/26/25.
//  Copyright (c) Huigyun Jeong. All rights reserved.
//
//  Licensed under the MIT License.
//

import SwiftUI

extension View {
    @ViewBuilder
    public func fullScreenCover<
        CoverTransition: Transition,
        CoverContent: View
    >(
        isPresented: Binding<Bool>,
        onDismiss: (() -> Void)? = nil,
        transition: CoverTransition,
        @ViewBuilder content: () -> CoverContent
    ) -> some View {
        self
            .modifier(
                FullScreenCoverModifier(
                    isPresented: isPresented,
                    onDismiss: onDismiss,
                    transition: transition,
                    coverContent: content
                )
            )
    }
}

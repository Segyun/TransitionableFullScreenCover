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
    /// Present a full screen cover view with transition
    /// - Parameters:
    ///   - isPresented: A binding to a Boolean value that determines whether to present the sheet.
    ///   - onDismiss: The closure to execute when dismissing the modal view.
    ///   - transition: A transition that applies to the modal view.
    ///   - content: A closure that returns the content of the modal view.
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

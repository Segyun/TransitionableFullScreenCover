//
//  FullScreenCoverModifier.swift
//  TransitionableFullScreenCover
//
//  Created by Huigyun Jeong on 12/26/25.
//  Copyright (c) Huigyun Jeong. All rights reserved.
//
//  Licensed under the MIT License.
//

import SwiftUI

public struct FullScreenCoverModifier<
    CoverTransition: Transition,
    CoverContent: View
>: ViewModifier {
    @Binding var isPresented: Bool
    let onDismiss: (() -> Void)?
    let transition: CoverTransition
    @ViewBuilder let coverContent: CoverContent

    @State private var isCoverPresented: Bool = false
    @State private var isContentPresented: Bool = false
    @State private var allowHitTesting: Bool = false

    public func body(content: Content) -> some View {
        content
            .fullScreenCover(
                isPresented: $isCoverPresented,
                onDismiss: onDismiss
            ) {
                ZStack {
                    if isContentPresented {
                        coverContent
                            .geometryGroup()
                            .transition(transition)
                    }
                }
                .presentationBackground(Color.clear)
                .allowsHitTesting(allowHitTesting)
            }
            .onChange(of: isPresented, initial: true) {
                if isPresented {
                    showCover()
                } else {
                    hideCover()
                }
            }
    }

    private func showCover() {
        withoutAnimation {
            isCoverPresented = true
        } completion: {
            withAnimation {
                isContentPresented = true
            } completion: {
                allowHitTesting = true
            }
        }
    }

    private func hideCover() {
        allowHitTesting = false
        withAnimation {
            isContentPresented = false
        } completion: {
            withoutAnimation {
                isCoverPresented = false
            }
        }
    }
}

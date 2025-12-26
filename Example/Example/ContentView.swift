//
//  ContentView.swift
//  Example
//
//  Created by Huigyun Jeong on 12/26/25.
//  Copyright (c) Huigyun Jeong. All rights reserved.
//
//  Licensed under the MIT License.
//

import SwiftUI
import TransitionableFullScreenCover

struct ContentView: View {
    @State private var isBlurPresented: Bool = false
    @State private var isScalePresented: Bool = false
    @State private var isSlidePresented: Bool = false
    @State private var isCustomPresented: Bool = false

    var body: some View {
        VStack {
            Button("Blur Replace") {
                isBlurPresented = true
            }
            .buttonStyle(.borderedProminent)
            .fullScreenCover(
                isPresented: $isBlurPresented,
                transition: .blurReplace
            ) {
                alert("Blur") {
                    isBlurPresented = false
                }
            }

            Button("Scale") {
                isScalePresented = true
            }
            .buttonStyle(.borderedProminent)
            .fullScreenCover(
                isPresented: $isScalePresented,
                transition: .scale
            ) {
                alert("Scale") {
                    isScalePresented = false
                }
            }

            Button("Slide") {
                isSlidePresented = true
            }
            .buttonStyle(.borderedProminent)
            .fullScreenCover(
                isPresented: $isSlidePresented,
                transition: .slide.combined(with: .opacity)
            ) {
                alert("Scale") {
                    isSlidePresented = false
                }
            }

            Button("Custom") {
                isCustomPresented = true
            }
            .buttonStyle(.borderedProminent)
            .fullScreenCover(
                isPresented: $isCustomPresented,
                transition: .custom
            ) {
                alert("Custom") {
                    isCustomPresented = false
                }
            }
        }
    }

    @ViewBuilder
    private func alert(_ title: String, action: @escaping () -> Void) -> some View {
        VStack {
            Text(title)

            Button("OK") {
                action()
            }
        }
        .padding()
        .background(.ultraThickMaterial, in: RoundedRectangle(cornerRadius: 16))
        .presentationBackground(.black.opacity(0.25))
    }
}

#Preview {
    ContentView()
}

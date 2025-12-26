//
//  WithoutAnimation.swift
//  TransitionableFullScreenCover
//
//  Created by Huigyun Jeong on 12/26/25.
//  Copyright (c) Huigyun Jeong. All rights reserved.
//
//  Licensed under the MIT License.
//

import SwiftUI

/// Executes a closure without any animation.
func withoutAnimation<Result>(
    _ body: () throws -> Result,
    completion: @escaping () -> Void = {}
) rethrows -> Result {
    var transaction: Transaction = .init()

    transaction.disablesAnimations = true

    return try withTransaction(transaction, body, completion: completion)
}

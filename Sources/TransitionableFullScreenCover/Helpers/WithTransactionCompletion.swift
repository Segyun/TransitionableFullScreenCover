//
//  WithTransactionCompletion.swift
//  TransitionableFullScreenCover
//
//  Created by Huigyun Jeong on 12/26/25.
//  Copyright (c) Huigyun Jeong. All rights reserved.
//
//  Licensed under the MIT License.
//

import SwiftUI

/// Executes a closure with the specified transaction and calls a completion handler when the transaction finishes.
func withTransaction<Result>(
    _ transaction: Transaction,
    _ body: () throws -> Result,
    completion: @escaping () -> Void
) rethrows -> Result {
    CATransaction.begin()

    defer {
        CATransaction.commit()
    }

    let result: Result = try withTransaction(transaction) {
        return try body()
    }

    CATransaction.setCompletionBlock {
        completion()
    }

    return result
}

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

func withTransaction<Result>(
    _ transaction: Transaction,
    _ body: () throws -> Result,
    completion: @escaping () -> Void
) rethrows -> Result {
    CATransaction.begin()

    defer {
        CATransaction.commit()
    }

    let result = try withTransaction(transaction) {
        return try body()
    }

    CATransaction.setCompletionBlock {
        completion()
    }

    return result
}

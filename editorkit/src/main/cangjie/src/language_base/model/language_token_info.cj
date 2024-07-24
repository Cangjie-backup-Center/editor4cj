/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base.model

public class TokenInfo<T> {
    private var start: UIntNative
    private var end: UIntNative
    private let name: String
    private var tsType: T

    public init(start: UIntNative, end: UIntNative, name: String, tsType: T) {
        this.start = start
        this.end = end
        this.name = name
        this.tsType = tsType
    }

    public func getStart(): UIntNative {
        this.start
    }

    public func getEnd(): UIntNative {
        this.end
    }

    public func getTsType(): T {
        this.tsType
    }

    public func getName(): String {
        this.name.toString()
    }

    public func setTsType(tsType: T) {
        this.tsType = tsType
    }

    public func setStart(start: UIntNative) {
        this.start = start
    }

    public func setEnd(end: UIntNative) {
        this.end = end
    }
}
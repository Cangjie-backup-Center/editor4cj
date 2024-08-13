/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_base.model

internal import ohos.base.Color

public class TokenColorInfo{
    private var start: Int32
    private var end: Int32
    private let color: Color

    public init(start: Int32, end: Int32, color: Color) {
        this.start = start
        this.end = end
        this.color = color
    }

    public func setStart(start: Int32) {
        this.start = start
    }

    public func getStart(): Int32 {
        this.start
    }

    public func setEnd(end: Int32) {
        this.end = end
    }
    public func getEnd(): Int32 {
        this.end
    }

    public func getColor(): Color {
        this.color
    }
}
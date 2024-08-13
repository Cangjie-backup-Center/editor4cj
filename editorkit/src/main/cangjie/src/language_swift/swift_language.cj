/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_swift

internal import editorkit.language_base.Language
internal import editorkit.language_swift.lexer.SwiftStyler

public class SwiftLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): SwiftStyler {
        return SwiftStyler(this.languageName)
    }
}
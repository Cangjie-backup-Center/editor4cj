/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_rust

internal import editorkit.language_base.Language
internal import editorkit.language_rust.lexer.RustStyler

public class RustLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): RustStyler {
        return RustStyler(this.languageName)
    }
}
/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_c

internal import editorkit.language_base.Language
internal import editorkit.language_c.lexer.CStyler

public class CLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): CStyler {
        CStyler(this.languageName)
    }
}
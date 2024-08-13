/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_bash

internal import editorkit.language_base.Language
internal import editorkit.language_bash.lexer.BashStyler

public class BashLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): BashStyler {
        BashStyler(this.languageName)
    }
}
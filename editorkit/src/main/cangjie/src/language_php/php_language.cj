/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_php

internal import editorkit.language_base.Language
internal import editorkit.language_php.lexer.PhpStyler

public class PhpLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): PhpStyler {
        PhpStyler(this.languageName)
    }
}
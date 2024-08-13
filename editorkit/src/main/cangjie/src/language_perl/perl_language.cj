/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_perl

internal import editorkit.language_base.Language
internal import editorkit.language_perl.lexer.PerlStyler

public class PerlLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): PerlStyler {
        PerlStyler(this.languageName)
    }
}
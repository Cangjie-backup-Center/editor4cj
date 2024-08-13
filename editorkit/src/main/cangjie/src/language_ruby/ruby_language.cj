/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_ruby

internal import editorkit.language_base.Language
internal import editorkit.language_ruby.lexer.RubyStyler

public class RubyLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): RubyStyler {
        RubyStyler(this.languageName)
    }
}
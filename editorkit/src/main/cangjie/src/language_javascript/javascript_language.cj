/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_javascript

internal import editorkit.language_base.Language
internal import editorkit.language_javascript.lexer.JavascriptStyler

public class JavascriptLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): JavascriptStyler {
        return JavascriptStyler(this.languageName)
    }
}
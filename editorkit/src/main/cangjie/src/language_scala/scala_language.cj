/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_scala

internal import editorkit.language_base.Language
internal import editorkit.language_scala.lexer.ScalaStyler

public class ScalaLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): ScalaStyler {
        ScalaStyler(this.languageName)
    }
}
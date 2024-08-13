/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_java

internal import editorkit.language_base.Language
internal import editorkit.language_java.lexer.JavaStyler

public class JavaLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): JavaStyler {
        return JavaStyler(this.languageName)
    }
}
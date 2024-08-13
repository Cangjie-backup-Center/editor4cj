/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_cpp

internal import editorkit.language_base.Language
internal import editorkit.language_cpp.lexer.CppStyler

public class CppLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): CppStyler {
        return CppStyler(this.languageName)
    }
}
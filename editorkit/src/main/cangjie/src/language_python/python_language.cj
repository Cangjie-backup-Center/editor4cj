/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_python

internal import editorkit.language_base.Language
internal import editorkit.language_python.lexer.PythonStyler

public class PythonLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): PythonStyler {
        return PythonStyler(this.languageName)
    }
}
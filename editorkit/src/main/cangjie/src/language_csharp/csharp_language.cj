/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_csharp

internal import editorkit.language_base.Language
internal import editorkit.language_csharp.lexer.CSharpStyler

public class CSharpLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): CSharpStyler {
        return CSharpStyler(this.languageName)
    }
}
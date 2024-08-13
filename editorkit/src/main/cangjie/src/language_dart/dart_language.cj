/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_dart

internal import editorkit.language_base.Language
internal import editorkit.language_dart.lexer.DartStyler

public class DartLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): DartStyler {
        DartStyler(this.languageName)
    }
}
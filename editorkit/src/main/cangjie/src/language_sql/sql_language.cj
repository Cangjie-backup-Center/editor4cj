/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_sql

internal import editorkit.language_base.Language
internal import editorkit.language_sql.lexer.SqlStyler

public class SqlLanguage <: Language {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func getStyler(): SqlStyler {
        SqlStyler(this.languageName)
    }
}
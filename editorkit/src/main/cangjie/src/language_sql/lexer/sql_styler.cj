/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_sql.lexer

internal import std.collection.ArrayList
internal import editorkit.language_base.model.SyntaxHighlightResult
internal import editorkit.language_base.model.TokenType
internal import editorkit.language_base.styler.LanguageStyler
internal import editorkit.treesitter.Tree

public class SqlStyler <: LanguageStyler {
    private var languageName: String

    public init(languageName: String) {
        this.languageName = languageName
    }

    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> {
        var syntaxHighlightResults = ArrayList<SyntaxHighlightResult>()
        let sqlProcessor = SqlProcessor()
        sqlProcessor.lexer(spansValue, oldTree, languageName)
        var lexer = sqlProcessor.getTokenList()

        for (tokenInfo in lexer) {
            match(tokenInfo.getTsType()) {
                case SQLTOKEN.NUMBER_LITERAL => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.NUMBER, tokenInfo.getStart(), tokenInfo.getEnd())
                                            syntaxHighlightResults.append(syntaxHighlightResult)
                case SQLTOKEN.GTEQ
                     | SQLTOKEN.LTEQ
                     | SQLTOKEN.LTGT
                     | SQLTOKEN.GT
                     | SQLTOKEN.LT
                     | SQLTOKEN.EQ
                     | SQLTOKEN.PLUS
                     | SQLTOKEN.MINUS
                     | SQLTOKEN.MULT
                     | SQLTOKEN.DIV
                     | SQLTOKEN.BACKTICK
                     | SQLTOKEN.LPAREN
                     | SQLTOKEN.RPAREN
                     | SQLTOKEN.LBRACK
                     | SQLTOKEN.RBRACK
                     | SQLTOKEN.COLON
                     | SQLTOKEN.XOR
                     | SQLTOKEN.BANG
                     | SQLTOKEN.SEMICOLON
                     | SQLTOKEN.COMMA
                     | SQLTOKEN.DOT=> var syntaxHighlightResult = SyntaxHighlightResult(TokenType.OPERATOR, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case SQLTOKEN.IDENTIFIER
                     | SQLTOKEN.WHITESPACE
                     | SQLTOKEN.BAD_CHARACTER => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.DEFAULT, tokenInfo.getStart(), tokenInfo.getEnd())
                                              syntaxHighlightResults.append(syntaxHighlightResult)
                case SQLTOKEN.REPLACE
                     | SQLTOKEN.MERGE
                     | SQLTOKEN.MATCHED
                     | SQLTOKEN.FULL
                     | SQLTOKEN.CROSS
                     | SQLTOKEN.LATERAL
                     | SQLTOKEN.NATURAL
                     | SQLTOKEN.OFF
                     | SQLTOKEN.PARTITION
                     | SQLTOKEN.LIMIT
                     | SQLTOKEN.OFFSET
                     | SQLTOKEN.CHANGE
                     | SQLTOKEN.ANALYZE
                     | SQLTOKEN.MODIFY
                     | SQLTOKEN.TABLES
                     | SQLTOKEN.COLUMNS
                     | SQLTOKEN.MATERIALIZED
                     | SQLTOKEN.TABLESPACE
                     | SQLTOKEN.SEQUENCE
                     | SQLTOKEN.INCREMENT
                     | SQLTOKEN.MINVALUE
                     | SQLTOKEN.MAXVALUE
                     | SQLTOKEN.NONE
                     | SQLTOKEN.OWNED
                     | SQLTOKEN.START
                     | SQLTOKEN.RESTART
                     | SQLTOKEN.FILTER
                     | SQLTOKEN.CAST
                     | SQLTOKEN.CASCADE
                     | SQLTOKEN.RESTRICT
                     | SQLTOKEN.WITHOUT
                     | SQLTOKEN.NO
                     | SQLTOKEN.DATA
                     | SQLTOKEN.RENAME
                     | SQLTOKEN.TO
                     | SQLTOKEN.SCHEMA
                     | SQLTOKEN.OWNER
                     | SQLTOKEN.ADMIN
                     | SQLTOKEN.ENCRYPTED
                     | SQLTOKEN.VALID
                     | SQLTOKEN.UNTIL
                     | SQLTOKEN.CONNECTION
                     | SQLTOKEN.ROLE
                     | SQLTOKEN.RESET
                     | SQLTOKEN.TEMP
                     | SQLTOKEN.TEMPORARY
                     | SQLTOKEN.UNLOGGED
                     | SQLTOKEN.LOGGED
                     | SQLTOKEN.CYCLE
                     | SQLTOKEN.EXCEPT
                     | SQLTOKEN.INTERSECT
                     | SQLTOKEN.RETURNING
                     | SQLTOKEN.BEGIN
                     | SQLTOKEN.COMMIT
                     | SQLTOKEN.ROLLBACK
                     | SQLTOKEN.TRANSACTION
                     | SQLTOKEN.OVER
                     | SQLTOKEN.NULLS
                     | SQLTOKEN.FIRST
                     | SQLTOKEN.AFTER
                     | SQLTOKEN.BEFORE
                     | SQLTOKEN.AFTER
                     | SQLTOKEN.WINDOW
                     | SQLTOKEN.RANGE
                     | SQLTOKEN.ROWS
                     | SQLTOKEN.GROUPS
                     | SQLTOKEN.UNBOUNDED
                     | SQLTOKEN.PRECEDING
                     | SQLTOKEN.LAST
                     | SQLTOKEN.FOLLOWING
                     | SQLTOKEN.EXCLUDE
                     | SQLTOKEN.CURRENT
                     | SQLTOKEN.ROW
                     | SQLTOKEN.TIES
                     | SQLTOKEN.OTHERS
                     | SQLTOKEN.ONLY
                     | SQLTOKEN.CONCURRENTLY
                     | SQLTOKEN.BTREE
                     | SQLTOKEN.HASH
                     | SQLTOKEN.GIST
                     | SQLTOKEN.SPGIST
                     | SQLTOKEN.GIN
                     | SQLTOKEN.BRIN
                     | SQLTOKEN.SIMILAR
                     | SQLTOKEN.PRESERVE
                     | SQLTOKEN.UNSIGNED

                     | SQLTOKEN.SEPARATOR
                     | SQLTOKEN.CASE
                     | SQLTOKEN.WHEN
                     | SQLTOKEN.THEN
                     | SQLTOKEN.DEFAULT
                     | SQLTOKEN.ELSE
                     | SQLTOKEN.END
                     | SQLTOKEN.FORCE
                     | SQLTOKEN.USING
                     | SQLTOKEN.USE
                     | SQLTOKEN.FOR
                     | SQLTOKEN.GENERATED
                     | SQLTOKEN.ALWAYS
                     | SQLTOKEN.COLLATE
                     | SQLTOKEN.ENGINE
                     | SQLTOKEN.EXPLAIN
                     | SQLTOKEN.VERBOSE
                     | SQLTOKEN.OVERWRITE
                     | SQLTOKEN.ADD
                     | SQLTOKEN.ALL
                     | SQLTOKEN.ALTER
                     | SQLTOKEN.AND
                     | SQLTOKEN.ANY
                     | SQLTOKEN.AS
                     | SQLTOKEN.ASC
                     | SQLTOKEN.AUTOINCREMENT
                     | SQLTOKEN.AVA
                     | SQLTOKEN.BETWEEN
                     | SQLTOKEN.BINARY
                     | SQLTOKEN.BIT
                     | SQLTOKEN.BLOB
                     | SQLTOKEN.BOOLEAN
                     | SQLTOKEN.BY
                     | SQLTOKEN.BYTE
                     | SQLTOKEN.CHAR
                     | SQLTOKEN.CHARACTER
                     | SQLTOKEN.COLUMN
                     | SQLTOKEN.CONSTRAINT
                     | SQLTOKEN.COUNT
                     | SQLTOKEN.COUNTER
                     | SQLTOKEN.CREATE
                     | SQLTOKEN.CURRENCY
                     | SQLTOKEN.DATABASE
                     | SQLTOKEN.DATE
                     | SQLTOKEN.DATETIME
                     | SQLTOKEN.DELETE
                     | SQLTOKEN.DESC
                     | SQLTOKEN.DISALLOW
                     | SQLTOKEN.DISTINCT
                     | SQLTOKEN.DISTINCTROW
                     | SQLTOKEN.DOUBLE
                     | SQLTOKEN.DROP
                     | SQLTOKEN.EXISTS
                     | SQLTOKEN.FLOAT
                     | SQLTOKEN.FOREIGN
                     | SQLTOKEN.FROM
                     | SQLTOKEN.GENERAL
                     | SQLTOKEN.GROUP
                     | SQLTOKEN.GUID
                     | SQLTOKEN.HAVING
                     | SQLTOKEN.INNER
                     | SQLTOKEN.INSERT
                     | SQLTOKEN.IGNORE
                     | SQLTOKEN.IF
                     | SQLTOKEN.IMP
                     | SQLTOKEN.IN
                     | SQLTOKEN.INDEX
                     | SQLTOKEN.INT
                     | SQLTOKEN.INTEGER
                     | SQLTOKEN.INTO
                     | SQLTOKEN.IS
                     | SQLTOKEN.JOIN
                     | SQLTOKEN.KEY
                     | SQLTOKEN.LEFT
                     | SQLTOKEN.LEVEL
                     | SQLTOKEN.LIKE
                     | SQLTOKEN.LOGICAL
                     | SQLTOKEN.LONG
                     | SQLTOKEN.LONGBINARY
                     | SQLTOKEN.LONGTEXT
                     | SQLTOKEN.MAX
                     | SQLTOKEN.MEMO
                     | SQLTOKEN.MIN
                     | SQLTOKEN.MOD
                     | SQLTOKEN.MONEY
                     | SQLTOKEN.NOT
                     | SQLTOKEN.NULL
                     | SQLTOKEN.NUMBER
                     | SQLTOKEN.NUMERIC
                     | SQLTOKEN.OLEOBJECT
                     | SQLTOKEN.ON
                     | SQLTOKEN.OPTION
                     | SQLTOKEN.OR
                     | SQLTOKEN.ORDER
                     | SQLTOKEN.OUTER
                     | SQLTOKEN.OWNERACCESS
                     | SQLTOKEN.PARAMETERS
                     | SQLTOKEN.PASSWORD
                     | SQLTOKEN.PERCENT
                     | SQLTOKEN.PIVOT
                     | SQLTOKEN.PRIMARY
                     | SQLTOKEN.REAL
                     | SQLTOKEN.REFERENCES
                     | SQLTOKEN.RIGHT
                     | SQLTOKEN.SELECT
                     | SQLTOKEN.SET
                     | SQLTOKEN.SHORT
                     | SQLTOKEN.SINGLE
                     | SQLTOKEN.SMALLINT
                     | SQLTOKEN.SOME
                     | SQLTOKEN.STDEV
                     | SQLTOKEN.STDEVP
                     | SQLTOKEN.STRING
                     | SQLTOKEN.SUM
                     | SQLTOKEN.TABLE
                     | SQLTOKEN.TEXT
                     | SQLTOKEN.TIME
                     | SQLTOKEN.TIMESTAMP
                     | SQLTOKEN.TOP
                     | SQLTOKEN.TRANSFORM
                     | SQLTOKEN.TYPE
                     | SQLTOKEN.UNION
                     | SQLTOKEN.UNIQUE
                     | SQLTOKEN.UPDATE
                     | SQLTOKEN.USER
                     | SQLTOKEN.VALUE
                     | SQLTOKEN.VALUES
                     | SQLTOKEN.VAR
                     | SQLTOKEN.VARBINARY
                     | SQLTOKEN.VARCHAR
                     | SQLTOKEN.VARP
                     | SQLTOKEN.VIEW
                     | SQLTOKEN.WHERE
                     | SQLTOKEN.WITH
                     | SQLTOKEN.YESNO
                     | SQLTOKEN.AVG
                     | SQLTOKEN.CURRENT_DATE
                     | SQLTOKEN.CURRENT_TIME
                     | SQLTOKEN.CURRENT_TIMESTAMP
                     | SQLTOKEN.CURRENT_USER
                     | SQLTOKEN.SESSION_USER
                     | SQLTOKEN.SYSTEM_USER
                     | SQLTOKEN.BIT_LENGTH
                     | SQLTOKEN.CHAR_LENGTH
                     | SQLTOKEN.EXTRACT
                     | SQLTOKEN.OCTET_LENGTH
                     | SQLTOKEN.POSITION
                     | SQLTOKEN.CONCATENATE
                     | SQLTOKEN.CONVERT
                     | SQLTOKEN.LOWER
                     | SQLTOKEN.SUBSTRING
                     | SQLTOKEN.TRANSLATE
                     | SQLTOKEN.TRIM
                     | SQLTOKEN.UPPER
                     | SQLTOKEN.TRUNCATE
                     | SQLTOKEN.DECLARE => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.KEYWORD, tokenInfo.getStart(), tokenInfo.getEnd())
                                        syntaxHighlightResults.append(syntaxHighlightResult)
                case SQLTOKEN.COMMENT => var syntaxHighlightResult = SyntaxHighlightResult(TokenType.COMMENT, tokenInfo.getStart(), tokenInfo.getEnd())
                                       syntaxHighlightResults.append(syntaxHighlightResult)
                case SQLTOKEN.EOF => break
            }
        }
        return syntaxHighlightResults
    }
}
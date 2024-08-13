/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_haskell.lexer

let LITERAL_ARRAY= Array<String>(["True", "False"])
let HASKELL_TYPE_ARRAY = Array<String>(["class", "where", "default", "data", "deriving", "forall", "import", "let", "in", "instance", "newtype", "type", "qualified",
"as", "hiding", "foreign", "infix", "infixr", "infixl", "family", "representational", "role", "nominal", "export", "phantom", "export", "module", "anyclass", "stock"])

func isHaskellType(str: String): Bool {
    if (HASKELL_TYPE_ARRAY.contains(str)) {
        return true
    }
    false
}

func isHaskellLiteralType(str: String): Bool {
    if (LITERAL_ARRAY.contains(str)) {
        return true
    }
    false
}

func getHaskellTokenFromStr(str: String, name: String): HASKELLTOKEN {
    if (isHaskellType(name)) {
        return HASKELLTOKEN.OTHER_KEY
    } else if (isHaskellLiteralType(name)) {
        return HASKELLTOKEN.BOOL_LITERAL
    }

    var token: HASKELLTOKEN = match (str) {
        // NUMBER
        case "integer" | "float" | "1" => HASKELLTOKEN.NUMBER_LITERAL

        // KEYWORD
        case "case" => HASKELLTOKEN.CASE
        case "of" => HASKELLTOKEN.OF
        case "do" => HASKELLTOKEN.DO
        case "if" => HASKELLTOKEN.IF
        case "else" => HASKELLTOKEN.ELSE
        case "then" => HASKELLTOKEN.THEN
        case "mdo" => HASKELLTOKEN.MDO
        case "by" => HASKELLTOKEN.BY
        case "name" | "pragma" | "cpp" | "calling_convention" | "label" | "_cond_quote_start" => HASKELLTOKEN.PRIMITIVE_TYPE
        case ";" => HASKELLTOKEN.SEMICOLON
        case "{" => HASKELLTOKEN.LBRACE
        case "}" => HASKELLTOKEN.RBRACE
        case "*" => HASKELLTOKEN.MULT
        case "." => HASKELLTOKEN.DOT
        case "=" => HASKELLTOKEN.EQ
        case "|" => HASKELLTOKEN.OR
        case "@" => HASKELLTOKEN.AT
        case "!" => HASKELLTOKEN.NOT
        case "~" => HASKELLTOKEN.TILDA
        case "%" => HASKELLTOKEN.MOD
        case "(" => HASKELLTOKEN.LPAREN
        case ")" => HASKELLTOKEN.RPAREN
        case "]" => HASKELLTOKEN.RBRACK
        case "::" => HASKELLTOKEN.COLON_COLON
        case "_" => HASKELLTOKEN.UNDERLINE
        case ".." => HASKELLTOKEN.DOT_DOT
        case "#" => HASKELLTOKEN.POUND
        case "=>" => HASKELLTOKEN.ARROW
        case "#)" => HASKELLTOKEN.POUND_RPAREN
        case "->." => HASKELLTOKEN.ARROW_DOT
        case "<-" => HASKELLTOKEN.LT_MINUS
        case "(#" => HASKELLTOKEN.LPAREN_POUND
        case "$" => HASKELLTOKEN.DOLLAR
        case "$$" => HASKELLTOKEN.DOLLAR_DOLLAR
        case "[" => HASKELLTOKEN.LBRACK
        case "|]" => HASKELLTOKEN.OR_RBRACK
        case "||" => HASKELLTOKEN.OROR
        case "||]" => HASKELLTOKEN.OROR_RBRACK
        case "," => HASKELLTOKEN.COMMA
        case "operator" | "constructor_operator" | "div"=> HASKELLTOKEN.OPERATOR
        case "->" => HASKELLTOKEN.MINUSGT
        case "'" => HASKELLTOKEN.SINGLEQUOTE
        case "`" => HASKELLTOKEN.BACKTICK
        case "''" => HASKELLTOKEN.SINGLE_SINGLE_QUOTE
        case "-" => HASKELLTOKEN.MINUS
        case "\\" => HASKELLTOKEN.BACKSLASH
        case "comment" | "haddock" => HASKELLTOKEN.COMMENT
        case "string" | "char" => HASKELLTOKEN.QUOTED_STRING
        case "e" | "t" | "p" | "d" | "implicit_variable" | "quasiquote_body" => HASKELLTOKEN.IDENTIFIER
        case "constructor" => HASKELLTOKEN.FUNCTION
        case "variable" => HASKELLTOKEN.VARIABLE
        case "module_id" => HASKELLTOKEN.IMPORT_ID
        case _ => HASKELLTOKEN.BAD_CHARACTER
    }
    token
}

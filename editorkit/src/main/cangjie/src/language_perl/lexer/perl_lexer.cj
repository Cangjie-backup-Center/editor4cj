/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_perl.lexer

let PERL_TYPE_ARRAY = Array<String>(["__FILE__", "__LINE__", "__PACKAGE__", "__SUB__", "__END__", "__DATA__", "my", "our", "local", "sub"])

func isPerlType(str: String): Bool {
    if (PERL_TYPE_ARRAY.contains(str)) {
        return true
    }
    false
}

func getPerlTokenFromStr(str: String, name: String): PERLTOKEN {
    if (isPerlType(name)) {
        return PERLTOKEN.PRIMITIVE_TYPE
    } else if (name == "isa") {
        return PERLTOKEN.IDENTIFIER
    } 

    var token: PERLTOKEN = match (str) {
        // NUMBER
        case "integer" | "floating_point" | "scientific_notation" | "hexadecimal" | "octal" => PERLTOKEN.NUMBER_LITERAL

        // KEYWORD
        case "if" => PERLTOKEN.IF
        case "elsif" => PERLTOKEN.ELSIF
        case "else" => PERLTOKEN.ELSE
        case "unless" => PERLTOKEN.UNLESS
        case "while" => PERLTOKEN.WHILE
        case "until" => PERLTOKEN.UNTIL
        case "for" => PERLTOKEN.FOR
        case "foreach" => PERLTOKEN.FOREACH
        case "next" => PERLTOKEN.NEXT
        case "last" => PERLTOKEN.LAST
        case "redo" => PERLTOKEN.REDO
        case "package" => PERLTOKEN.PACKAGE
        case "use" => PERLTOKEN.USE
        case "require" => PERLTOKEN.REQUIRE
        case "return" => PERLTOKEN.RETURN
        case "goto" => PERLTOKEN.GOTO
        case "when" => PERLTOKEN.WHEN
        case "continue" => PERLTOKEN.CONTINUE
        case "regex_option" | "regex_option_for_substitution" => PERLTOKEN.REGEX_OPTION
        
        case "true" => PERLTOKEN.TRUE
        case "false" => PERLTOKEN.FALSE

        case "scalar_variable" | "special_scalar_variable" => PERLTOKEN.QUANTIFIED_VARIABLES

        case "(" | "start_delimiter" => PERLTOKEN.LPAREN
        case ")" | "end_delimiter" => PERLTOKEN.RPAREN
        case "<<" => PERLTOKEN.LTLT
        case "..." => PERLTOKEN.DOT_DOT_DOT
        case "->" => PERLTOKEN.ARROW
        case ":" => PERLTOKEN.COLON
        case "=" => PERLTOKEN.EQ
        case "{" => PERLTOKEN.LBRACE
        case "}" => PERLTOKEN.RBRACE
        case "::" => PERLTOKEN.COLON_COLON
        case "++" => PERLTOKEN.PLUSPLUS
        case "--" => PERLTOKEN.MINUSMINUS
        case "!" => PERLTOKEN.NOT
        case "~" => PERLTOKEN.TILDA
        case "+" => PERLTOKEN.PLUS
        case "-" => PERLTOKEN.MINUS
        case "*" => PERLTOKEN.MULT
        case "/" => PERLTOKEN.DIV
        case "%" => PERLTOKEN.MOD
        case "." => PERLTOKEN.DOT
        case ">>" => PERLTOKEN.GTGT
        case "<" => PERLTOKEN.LT
        case ">" => PERLTOKEN.GT
        case "<=" => PERLTOKEN.LTEQ
        case ">=" => PERLTOKEN.GTEQ
        case "==" => PERLTOKEN.EQEQ
        case "!=" => PERLTOKEN.NOTEQ
        case "<=>" => PERLTOKEN.THREE_WAY_COMPARE
        case "&" => PERLTOKEN.AND
        case "|" => PERLTOKEN.OR
        case "^" => PERLTOKEN.XOR
        case "&&" => PERLTOKEN.ANDAND
        case "||" => PERLTOKEN.OROR
        case "+=" => PERLTOKEN.PLUSEQ
        case "*=" => PERLTOKEN.MULTEQ
        case "&=" => PERLTOKEN.ANDEQ
        case "<<=" => PERLTOKEN.LTLTEQ
        case "-=" => PERLTOKEN.MINUSEQ
        case "/=" => PERLTOKEN.DIVEQ
        case "|=" => PERLTOKEN.OREQ
        case ">>=" => PERLTOKEN.GTGTEQ
        case "%=" => PERLTOKEN.MODEQ
        case "^=" => PERLTOKEN.XOREQ
        case ">" => PERLTOKEN.GT
        case "&" => PERLTOKEN.AND
        case "[" => PERLTOKEN.LBRACK
        case "]" => PERLTOKEN.RBRACK
        case "@" => PERLTOKEN.AT
        case "," => PERLTOKEN.COMMA
        case "**" => PERLTOKEN.MULT_MULT
        case "=~" => PERLTOKEN.EQ_TILDA
        case "!~" => PERLTOKEN.NOT_TILDA
        case "x" => PERLTOKEN.SMULT
        case ".." => PERLTOKEN.DOT_DOT
        case "**=" => PERLTOKEN.MULT_MULT_EQ
        case "&.=" => PERLTOKEN.AND_DOT_EQ
        case "&&=" => PERLTOKEN.AND_AND_EQ
        case "|.=" => PERLTOKEN.OR_DOT_EQ
        case "||=" => PERLTOKEN.OR_OR_EQ
        case ".=" => PERLTOKEN.DOT_EQ
        case "^.=" => PERLTOKEN.XOR_DOT_EQ
        case "//=" => PERLTOKEN.SLASH_SLASH_EQ
        case "X=" => PERLTOKEN.SMULTI_EQ
        case "->{" => PERLTOKEN.MINUS_GT_LBRACE
        case "->[" => PERLTOKEN.MINUS_GT_LBRACK
        case "$" => PERLTOKEN.DOLLAR
        case "#" => PERLTOKEN.POUND
        case ";" => PERLTOKEN.SEMICOLON
        case "?" => PERLTOKEN.QUEST
        case "and" | "or" | "xor" | "not" => PERLTOKEN.SOPERATOR
        case "fat_comma" => PERLTOKEN.FAT_COMMA
        case "~~" => PERLTOKEN.TILDA_TILDA
        case "//" | "separator_delimiter" | "\\" | "prototype" => PERLTOKEN.SLASH_SLASH

        case "comments" | "pod_statement" => PERLTOKEN.COMMENT

        case "string_single_quoted" | "string_double_quoted" | "word_list_qw" | "'" | "\"" | "q" | "qq" | "qx" | "`" | "qw" | "heredoc_initializer" |
        "string_q_quoted" | "string_qq_quoted" | "command_qx_quoted" | "backtick_quoted" | "heredoc_end_identifier" => PERLTOKEN.QUOTED_STRING

        case "escape_sequence" => PERLTOKEN.WHITESPACE

        case "identifier" | "state" | "parent" | "constant" | "feature" | "import" | "subs" | "regex_pattern" | "regex_option_for_transliteration" => PERLTOKEN.IDENTIFIER

        case "BEGIN" | "UNITCHECK" | "CHECK" | "INIT" | "END" | "no" | "lt" | "gt" | "le" | "ge" | "eq" | "ne" | "cmp" | "grep" | "map" |
         "join" | "sort" | "unpack" | "bless" | "m" | "qr" | "s" | "tr" | "y" => PERLTOKEN.FUNCTION

        case _ => PERLTOKEN.BAD_CHARACTER
    }

    token
}

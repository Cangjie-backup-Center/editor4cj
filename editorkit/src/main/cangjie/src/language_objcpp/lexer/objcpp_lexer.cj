/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objcpp.lexer

let OBJCPP_TYPE_ARRAY = Array<String>(["inline", "in", "out", "inout", "bycopy", "byref", "oneway", "IBOutlet", "signed", "unsigned", "long", "short", "@defs",
"@protocol", "@class", "@interface", "@end", "private", "public", "protected", "package", "@property", "NS_AVAILABLE", "NS_AVAILABLE_IOS", "API_AVAILABLE", 
"API_UNAVAILABLE", "API_DEPRECATED", "NS_DEPRECATED_IOS", "NS_SWIFT_NAME", "nonnull", "nullable", "null_resettable", "unsafe_unretained", "null_unspecified",
"direct", "readwrite", "readonly", "strong", "weak", "copy", "assign", "retain", "atomic", "nonatomic", "class", "@implementation", "@synthesize", "@dynamic",
"self", "super", "id", "instancetype", "Class", "Method", "SEL", "IMP", "BOOL", "@selector", "@encode", "YES", "NO", "__has_include", "public", "private", 
"protected", "class", "override", "final", "virtual", "explicit", "typename", "template", "friend", "noexcept", "namespace", "this", "thread_local", "_Complex", 
"mutable", "constexpr", "nullptr", "noexcept"])

func isObjCppType(str: String): Bool {
    if (OBJCPP_TYPE_ARRAY.contains(str)) {
        return true
    }
    false
}

func getObjCppTokenFromStr(str: String, name: String): OBJCPPTOKEN {
    if (isObjCppType(name)) {
        return OBJCPPTOKEN.PRIMITIVE_TYPE
    }

    var token: OBJCPPTOKEN = match (str) {
        // NUMBER
        case "number_literal" => OBJCPPTOKEN.NUMBER_LITERAL

        // KEYWORD
        case "typedef" => OBJCPPTOKEN.TYPEDEF
        case "extern" => OBJCPPTOKEN.EXTERN
        case "static" => OBJCPPTOKEN.STATIC
        case "auto" => OBJCPPTOKEN.AUTO
        case "register" => OBJCPPTOKEN.REGISTER
        case "const" => OBJCPPTOKEN.CONST
        case "volatile" => OBJCPPTOKEN.VOLATILE
        case "restrict" => OBJCPPTOKEN.RESTRICT
        case "enum" => OBJCPPTOKEN.ENUM
        case "struct" => OBJCPPTOKEN.STRUCT
        case "union" => OBJCPPTOKEN.UNION
        case "if" => OBJCPPTOKEN.IF
        case "else" => OBJCPPTOKEN.ELSE
        case "switch" => OBJCPPTOKEN.SWITCH
        case "case" => OBJCPPTOKEN.CASE
        case "default" => OBJCPPTOKEN.DEFAULT
        case "while" => OBJCPPTOKEN.WHILE
        case "do" => OBJCPPTOKEN.DO
        case "for" => OBJCPPTOKEN.FOR
        case "return" => OBJCPPTOKEN.RETURN
        case "break" => OBJCPPTOKEN.BREAK
        case "continue" => OBJCPPTOKEN.CONTINUE
        case "goto" => OBJCPPTOKEN.GOTO
        case "sizeof" => OBJCPPTOKEN.SIZEOF
        case "optional" => OBJCPPTOKEN.OPTIONAL
        case "required" => OBJCPPTOKEN.REQUIRED
        case "@try" => OBJCPPTOKEN.TRY
        case "@catch" => OBJCPPTOKEN.CATCH
        case "@finally" => OBJCPPTOKEN.FINALLY
        case "@throw" => OBJCPPTOKEN.THROW
        case "@autoreleasepool" => OBJCPPTOKEN.AUTORELEASEPOOL
        case "@synchronized" => OBJCPPTOKEN.SYNCCHRONIZED
        case "new" => OBJCPPTOKEN.NEW
        case "catch" => OBJCPPTOKEN.CATCH
        case "try" => OBJCPPTOKEN.TRY
        case "delete" => OBJCPPTOKEN.DELETE
        case "throw" => OBJCPPTOKEN.THROW
        case "using" => OBJCPPTOKEN.USING
        case "pragma" => OBJCPPTOKEN.PROGRAMA
        
        case "nil" | "null" => OBJCPPTOKEN.NULL
        case "true" => OBJCPPTOKEN.TRUE
        case "false" => OBJCPPTOKEN.FALSE

        case "primitive_type" => OBJCPPTOKEN.PRIMITIVE_TYPE

        case "type_identifier" => OBJCPPTOKEN.TYPE_IDENTIFIER

        case "!" => OBJCPPTOKEN.NOT
        case "~" => OBJCPPTOKEN.TILDA
        case "-" => OBJCPPTOKEN.MINUS
        case "+" => OBJCPPTOKEN.PLUS
        case "*" => OBJCPPTOKEN.MULT
        case "/" => OBJCPPTOKEN.DIV
        case "%" => OBJCPPTOKEN.MOD
        case "||" => OBJCPPTOKEN.OROR
        case "&&" => OBJCPPTOKEN.ANDAND
        case "|" => OBJCPPTOKEN.OR
        case "^" => OBJCPPTOKEN.XOR
        case "&" => OBJCPPTOKEN.AND
        case "==" => OBJCPPTOKEN.EQEQ
        case "!=" => OBJCPPTOKEN.NOTEQ
        case ">" => OBJCPPTOKEN.GT
        case ">=" => OBJCPPTOKEN.GTEQ
        case "<=" => OBJCPPTOKEN.LTEQ
        case "<" => OBJCPPTOKEN.LT
        case "<<" => OBJCPPTOKEN.LTLT
        case ">>" => OBJCPPTOKEN.GTGT
        case ";" => OBJCPPTOKEN.SEMICOLON
        case "{" => OBJCPPTOKEN.LBRACE
        case "}" => OBJCPPTOKEN.RBRACE
        case "[" => OBJCPPTOKEN.LBRACK
        case "]" => OBJCPPTOKEN.RBRACK
        case "=" => OBJCPPTOKEN.EQ
        case "*=" => OBJCPPTOKEN.MULTEQ
        case "/=" => OBJCPPTOKEN.DIVEQ
        case "%=" => OBJCPPTOKEN.MODEQ
        case "+=" => OBJCPPTOKEN.PLUSEQ
        case "-=" => OBJCPPTOKEN.MINUSEQ
        case "<<=" => OBJCPPTOKEN.LTLTEQ
        case ">>=" => OBJCPPTOKEN.GTGTEQ
        case "&=" => OBJCPPTOKEN.ANDEQ
        case "^=" => OBJCPPTOKEN.XOREQ
        case "|=" => OBJCPPTOKEN.OREQ
        case "--" => OBJCPPTOKEN.MINUSMINUS
        case "++" => OBJCPPTOKEN.PLUSPLUS
        case "(" => OBJCPPTOKEN.LPAREN
        case ")" => OBJCPPTOKEN.RPAREN
        case "." => OBJCPPTOKEN.DOT
        case ":" => OBJCPPTOKEN.COLON
        case "->" => OBJCPPTOKEN.ARROW
        case "..." => OBJCPPTOKEN.DOT_DOT_DOT
        case "," => OBJCPPTOKEN.COMMA
        case "@" => OBJCPPTOKEN.AT
        case ".*" => OBJCPPTOKEN.DOT_MULT
        case "->*" => OBJCPPTOKEN.ARROW_MULT
        case "()" => OBJCPPTOKEN.LPAREN_RPAREN
        case "[]" => OBJCPPTOKEN.LBRACK_RBRACK
        case "::" => OBJCPPTOKEN.COLON_COLON
        case "[[" => OBJCPPTOKEN.LBRACK_LBRACK
        case "]]" => OBJCPPTOKEN.RBRACK_RBRACK
        case "or" => OBJCPPTOKEN.SOR
        case "and" => OBJCPPTOKEN.SAND
        case "bitor" => OBJCPPTOKEN.SBITOR
        case "xor" => OBJCPPTOKEN.SXOR
        case "bitand" => OBJCPPTOKEN.SBITAND
        case "not_eq" => OBJCPPTOKEN.SNOT_EQ
        case "and_eq" => OBJCPPTOKEN.SAND_EQ
        case "or_eq" => OBJCPPTOKEN.SOR_EQ
        case "xor_eq" => OBJCPPTOKEN.SXOR_EQ
        case "not" => OBJCPPTOKEN.SNOT
        case "<=>" => OBJCPPTOKEN.THREE_WAY_COMPARE

        case "#import" | "#include" | "#define" | "#if" | "#endif" | "#ifdef" | "#ifndef" | "#else" | "#elif" | "preproc_directive" | "defined" => OBJCPPTOKEN.PREPROCESSOR

        case "comment" => OBJCPPTOKEN.COMMENT

        case "preproc_arg" | "\"\"" | "'" | "\"" | "system_lib_string" | "concatenated_string" | "string_literal" | "char_literal" | "L'" | "u'" | "U'" | "u8'" | "L\"" | "u\"" | "U\"" | "u8\"" | "raw_string_literal" => OBJCPPTOKEN.QUOTED_STRING

        case "\n" | "escape_sequence" => OBJCPPTOKEN.WHITESPACE

        case "user_defined_literal" | "literal_suffix" => OBJCPPTOKEN.PLATFORM_VERSION

        case "__attribute__" | "__declspec" | "__based" | "__cdecl" | "__clrcall" | "__stdcall" | "__fastcall" | "__thiscall" | "__vectorcall" | "field_identifier" | "identifier" | "__attribute" | "__unaligned" |
        "__autoreleasing" | "__nullable" | "__nonnull" | "__strong" | "__weak" | "__bridge" | "__bridge_transfer" | "__bridge_retained" | "__unsafe_unretained" | "__block" | "__kindof" | "__unused" | "_Nullable" |
        "_Nonnull" | "_Nullable_result" | "_Null_unspecified" | "__complex" | "_unaligned" | "IBInspectable" | "@compatibility_alias" | "@import" | "_Atomic" | "module_string" | "__covariant" | "__contravariant" | "NS_UNAVAILABLE" | 
        "DEPRECATED_ATTRIBUTE" | "UI_APPEARANCE_SELECTOR" | "UNAVAILABLE_ATTRIBUTE" | "NS_REFINED_FOR_SWIFT" | "NS_NONATOMIC_IOSONLY" | "DISPATCH_QUEUE_REFERENCE_TYPE" | "NS_NOESCAPE" | "NS_VALID_UNTIL_END_OF_SCOPE" |
        "namespace_identifier" | "concept" | "co_return" | "co_yield" | "co_await" | "requires" | "operator" | "ms_restrict_modifier" | "ms_unsigned_ptr_modifier" | "ms_signed_ptr_modifier" | "constinit" | "consteval" | "compl" => OBJCPPTOKEN.IDENTIFIER

        case "ios" | "tvos" | "macos" | "watchos" | "macosx" | "typeof" | "@available" | "NS_FORMAT_FUNCTION" | "CF_FORMAT_FUNCTION" | "NS_SWIFT_UNAVAILABLE" | "NS_EXTENSION_UNAVAILABLE_IOS" | "NS_ENUM" | "NS_ENUM_AVAILABLE_IOS" | 
        "NS_ENUM_DEPRECATED_IOS" | "NS_CLASS_DEPRECATED_IOS" | "NS_CLASS_AVAILABLE_IOS" | "__IOS_AVAILABLE" | "NS_ERROR_ENUM" | "NS_OPTIONS" | "DEPRECATED_MSG_ATTRIBUTE" | "__typeof" | "__typeof__" | "__deprecated_msg" | "__deprecated_enum_msg" | 
        "__builtin_available" | "__GENERICS" | "va_arg" | "static_assert" => OBJCPPTOKEN.FUNCTION

        case _ => OBJCPPTOKEN.BAD_CHARACTER
    }

    token
}

/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.language_objc.lexer

let OBJC_TYPE_ARRAY = Array<String>(["bool", "char", "div_t", "double", "float", "int", "ldiv_t", "long", "short",
"signed", "size_t", "unsigned", "void", "wchar_t", "@protocol", "@end", "@class", "@interface", "@property",
"id", "instancetype", "self", "Class", "Method", "inline", "in", "out", "inout", "bycopy", "byref", "oneway", 
"IBOutlet", "strong", "nonatomic", "direct", "readwrite", "readonly", "weak", "copy", "class", "assign", "retain", 
"atomic", "nonnull", "nullable", "null_resettable", "null_unspecified", "private", "public", "protected", "package", 
"super", "unsafe_unretained", "API_AVAILABLE", "SEL", "IMP", "BOOL", "YES", "NO", "NS_AVAILABLE", "NS_AVAILABLE_IOS", 
"API_UNAVAILABLE", "API_DEPRECATED", "NS_SWIFT_NAME", "NS_DEPRECATED_IOS", "__objc_no", "__objc_yes", "@selector", 
"@encode", "@implementation", "@synthesize", "@dynamic", "@defs", "__has_include"])

func isObjCType(str: String): Bool {
    if (OBJC_TYPE_ARRAY.contains(str)) {
        return true
    }
    false
}

func getObjCTokenFromStr(str: String, name: String): OBJCTOKEN {
    if (isObjCType(name)) {
        return OBJCTOKEN.PRIMITIVE_TYPE
    }

    var token: OBJCTOKEN = match (str) {
        // NUMBER
        case "number_literal" => OBJCTOKEN.NUMBER_LITERAL

        // KEYWORD
        case "typedef" => OBJCTOKEN.TYPEDEF
        case "extern" => OBJCTOKEN.EXTERN
        case "static" => OBJCTOKEN.STATIC
        case "auto" => OBJCTOKEN.AUTO
        case "register" => OBJCTOKEN.REGISTER
        case "const" => OBJCTOKEN.CONST
        case "volatile" => OBJCTOKEN.VOLATILE
        case "restrict" => OBJCTOKEN.RESTRICT
        case "enum" => OBJCTOKEN.ENUM
        case "struct" => OBJCTOKEN.STRUCT
        case "union" => OBJCTOKEN.UNION
        case "if" => OBJCTOKEN.IF
        case "else" => OBJCTOKEN.ELSE
        case "switch" => OBJCTOKEN.SWITCH
        case "case" => OBJCTOKEN.CASE
        case "default" => OBJCTOKEN.DEFAULT
        case "while" => OBJCTOKEN.WHILE
        case "do" => OBJCTOKEN.DO
        case "for" => OBJCTOKEN.FOR
        case "return" => OBJCTOKEN.RETURN
        case "break" => OBJCTOKEN.BREAK
        case "continue" => OBJCTOKEN.CONTINUE
        case "goto" => OBJCTOKEN.GOTO
        case "sizeof" => OBJCTOKEN.SIZEOF
        case "optional" => OBJCTOKEN.OPTIONAL
        case "required" => OBJCTOKEN.REQUIRED
        case "@try" => OBJCTOKEN.TRY
        case "@catch" => OBJCTOKEN.CATCH
        case "@finally" => OBJCTOKEN.FINALLY
        case "@throw" => OBJCTOKEN.THROW
        case "@autoreleasepool" => OBJCTOKEN.AUTORELEASEPOOL
        case "@synchronized" => OBJCTOKEN.SYNCCHRONIZED
        case "#import" => OBJCTOKEN.IMPORT
        
        case "nil" | "null" => OBJCTOKEN.NULL
        case "true" => OBJCTOKEN.TRUE
        case "false" => OBJCTOKEN.FALSE

        case "primitive_type" => OBJCTOKEN.PRIMITIVE_TYPE

        case "type_identifier" => OBJCTOKEN.TYPE_IDENTIFIER

        case "!" => OBJCTOKEN.NOT
        case "~" => OBJCTOKEN.TILDA
        case "-" => OBJCTOKEN.MINUS
        case "+" => OBJCTOKEN.PLUS
        case "*" => OBJCTOKEN.MULT
        case "/" => OBJCTOKEN.DIV
        case "%" => OBJCTOKEN.MOD
        case "||" => OBJCTOKEN.OROR
        case "&&" => OBJCTOKEN.ANDAND
        case "|" => OBJCTOKEN.OR
        case "^" => OBJCTOKEN.XOR
        case "&" => OBJCTOKEN.AND
        case "==" => OBJCTOKEN.EQEQ
        case "!=" => OBJCTOKEN.NOTEQ
        case ">" => OBJCTOKEN.GT
        case ">=" => OBJCTOKEN.GTEQ
        case "<=" => OBJCTOKEN.LTEQ
        case "<" => OBJCTOKEN.LT
        case "<<" => OBJCTOKEN.LTLT
        case ">>" => OBJCTOKEN.GTGT
        case ";" => OBJCTOKEN.SEMICOLON
        case "{" => OBJCTOKEN.LBRACE
        case "}" => OBJCTOKEN.RBRACE
        case "[" => OBJCTOKEN.LBRACK
        case "]" => OBJCTOKEN.RBRACK
        case "=" => OBJCTOKEN.EQ
        case "*=" => OBJCTOKEN.MULTEQ
        case "/=" => OBJCTOKEN.DIVEQ
        case "%=" => OBJCTOKEN.MODEQ
        case "+=" => OBJCTOKEN.PLUSEQ
        case "-=" => OBJCTOKEN.MINUSEQ
        case "<<=" => OBJCTOKEN.LTLTEQ
        case ">>=" => OBJCTOKEN.GTGTEQ
        case "&=" => OBJCTOKEN.ANDEQ
        case "^=" => OBJCTOKEN.XOREQ
        case "|=" => OBJCTOKEN.OREQ
        case "--" => OBJCTOKEN.MINUSMINUS
        case "++" => OBJCTOKEN.PLUSPLUS
        case "(" => OBJCTOKEN.LPAREN
        case ")" => OBJCTOKEN.RPAREN
        case "." => OBJCTOKEN.DOT
        case ":" => OBJCTOKEN.COLON
        case "->" => OBJCTOKEN.ARROW
        case "..." => OBJCTOKEN.DOT_DOT_DOT
        case "," => OBJCTOKEN.COMMA
        case "@" => OBJCTOKEN.AT

        case "#include" | "#define" | "#if" | "#endif" | "#ifdef" | "#ifndef" | "#else" | "#elif" | "preproc_directive" | "defined" => OBJCTOKEN.PREPROCESSOR

        case "comment" => OBJCTOKEN.COMMENT

        case "preproc_arg" | "'" | "\"" | "system_lib_string" | "concatenated_string" | "string_literal" | "char_literal" | "L'" | "u'" | "U'" | "u8'" | "L\"" | "u\"" | "U\"" | "u8\"" => OBJCTOKEN.QUOTED_STRING

        case "\n" | "escape_sequence" => OBJCTOKEN.WHITESPACE

        case "__attribute__" | "__declspec" | "__based" | "__cdecl" | "__clrcall" | "__stdcall" | "__fastcall" | "__thiscall" | "__vectorcall" | "field_identifier" | "identifier" | "__attribute" | "__unaligned" |
        "__autoreleasing" | "__nullable" | "__nonnull" | "__strong" | "__weak" | "__bridge" | "__bridge_transfer" | "__bridge_retained" | "__unsafe_unretained" | "__block" | "__kindof" | "__unused" | "_Nullable" |
        "_Nonnull" | "_Nullable_result" | "_Null_unspecified" | "__complex" | "_unaligned" | "IBInspectable" | "@compatibility_alias" | "@import" | "_Atomic" | "module_string" | "__covariant" | "__contravariant" | "NS_UNAVAILABLE" | 
        "DEPRECATED_ATTRIBUTE" | "UI_APPEARANCE_SELECTOR" | "UNAVAILABLE_ATTRIBUTE" | "NS_REFINED_FOR_SWIFT" | "NS_NONATOMIC_IOSONLY" | "DISPATCH_QUEUE_REFERENCE_TYPE" | "NS_NOESCAPE" | "NS_VALID_UNTIL_END_OF_SCOPE" => OBJCTOKEN.IDENTIFIER

        case "ios" | "tvos" | "macos" | "watchos" | "macosx" | "typeof" | "@available" | "NS_FORMAT_FUNCTION" | "CF_FORMAT_FUNCTION" | "NS_SWIFT_UNAVAILABLE" | "NS_EXTENSION_UNAVAILABLE_IOS" | "NS_ENUM" | "NS_ENUM_AVAILABLE_IOS" | 
        "NS_ENUM_DEPRECATED_IOS" | "NS_CLASS_DEPRECATED_IOS" | "NS_CLASS_AVAILABLE_IOS" | "__IOS_AVAILABLE" | "NS_ERROR_ENUM" | "NS_OPTIONS" | "DEPRECATED_MSG_ATTRIBUTE" | "__typeof" | "__typeof__" | "__deprecated_msg" | "__deprecated_enum_msg" | 
        "__builtin_available" | "__GENERICS" | "va_arg" => OBJCTOKEN.FUNCTION

        case "platform_version" => OBJCTOKEN.PLATFORM_VERSION

        case _ => OBJCTOKEN.BAD_CHARACTER
    }

    token
}

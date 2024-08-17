/* Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved. */

package editorkit.treesitter

internal import std.sync.*
internal import std.core.*
internal import ohos.base.*

foreign {
   func dlopen(libname: CString, mode: Int64): CPointer<Unit>
   func dlsym(handle: CPointer<Unit>, symname: CString): CPointer<Unit>
   func dlerror(): CString
   func dlclose(handle: CPointer<Unit>): Int64
}

@C
public struct TSNode {
    var context = VArray<UInt32, $4>(item: 0)
    let id = CPointer<Unit>()
    let tree = CPointer<Unit>()
}

@C
public struct TSTreeCursor {
    let tree = CPointer<Unit>()
    let id = CPointer<Unit>()
    var context = VArray<UInt32, $2>(item: 0)
}

@C
public struct TSPoint {
    let row: UInt32
    let column: UInt32

    init(row: UInt32, column: UInt32) {
        this.row = row
        this.column = column
    }
}

@C
public struct TSRange {
    let start_point: TSPoint = TSPoint(0, 0)
    let end_point: TSPoint = TSPoint(4294967295, 4294967295)
    let start_byte: UInt32 = 0
    let end_byte: UInt32 = 4294967295
}

@C
public struct TSInputEdit {
    let start_byte: UInt32
    let old_end_byte: UInt32
    let new_end_byte: UInt32
    let start_point: TSPoint
    let old_end_point: TSPoint
    let new_end_point: TSPoint

    init(start_byte: UInt32, old_end_byte: UInt32, new_end_byte: UInt32, start_point: TSPoint, old_end_point: TSPoint, new_end_point: TSPoint) {
        this.start_byte = start_byte
        this.old_end_byte = old_end_byte
        this.new_end_byte = new_end_byte
        this.start_point = start_point
        this.old_end_point = old_end_point
        this.new_end_point = new_end_point
    }
}

public class DynlibMap {
    public DynlibMap(public var dynlibPath: String, public var handle: CPointer<Unit>, public var isInit: AtomicBool) {}

    public func close() {
        if (!this.handle.isNull()) {
            unsafe { dlclose(this.handle) }
        }
    }
}

let dynlibPathArray = Array<String>(["/data/storage/el1/bundle/libs/arm64/liblanguage_parser.so", "/data/storage/el1/bundle/libs/arm64/libtree_sitter.so",
                                     "/data/storage/el1/bundle/libs/arm64/libcj_parser.so", "/data/storage/el1/bundle/libs/arm64/libobjcpp_parser.so"])
public var gDynlibMapArray = Array<DynlibMap>(4, { i: Int64 => DynlibMap(dynlibPathArray[i], CPointer<Unit>(), AtomicBool(false))} )

public func loadLib(dynlibPath: CString, dynlib: DynlibMap): Unit {
    while (true) {
        if (!dynlib.handle.isNull()) {
            return
        } else if (dynlib.isInit.compareAndSwap(false, true)) {
            dynlib.handle = unsafe { dlopen(dynlibPath, 1) }

            if (dynlib.handle.isNull()) {
                let errInfo = unsafe { dlerror() }
                AppLog.info("could not load the dynamic library: ${dynlibPath.toString()}\n, ${errInfo.toString()}")
                unsafe { LibC.free(errInfo) }
            } else {
                return
            }
        }
    }
}

public func findFunc(index: Int64, symname: CString): CPointer<Unit> {
    var cjFunc = CPointer<Unit>()
    if (gDynlibMapArray[index].handle.isNull()) {
        initLib()
    }
    cjFunc = unsafe { dlsym(gDynlibMapArray[index].handle, symname) }
    if (cjFunc.isNull()) {
        AppLog.info("could not find function: ${symname.toString()}\n")
    }
    cjFunc
}

public func initLib() {
    var id = 0
    for (dynlibPath in dynlibPathArray) {
        let symname = unsafe { LibC.mallocCString(dynlibPath) }
        loadLib(symname, gDynlibMapArray[id])
        unsafe { LibC.free(symname) }
        id ++
    }
}

public func deinitLib() {
    for (dynlibMap in gDynlibMapArray) {
        dynlibMap.close()
    }
}

// load functions in liblanguage_parser.so
public func treesitterLanguage(name: String): CPointer<Unit> {
	var languageRes = CPointer<Unit>()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString(name) }
    var cjFunc = findFunc(0, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<()->CPointer<Unit>>(cjFunc)
        languageRes = unsafe { f() }
    }
    return languageRes
}

// load function in libcj_parser.so
public func treesitterCangjie(): CPointer<Unit> {
	var cangjieRes = CPointer<Unit>()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("tree_sitter_char") }
    var cjFunc = findFunc(2, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<()->CPointer<Unit>>(cjFunc)
        cangjieRes = unsafe { f() }
    }
    return cangjieRes
}

// load function in libobjcpp_parser.so
public func treesitterObjCpp(): CPointer<Unit> {
	var objcppRes = CPointer<Unit>()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("tree_sitter_objcpp") }
    var cjFunc = findFunc(3, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<()->CPointer<Unit>>(cjFunc)
        objcppRes = unsafe { f() }
    }
    return objcppRes
}

// load ts_parser_new in libtree_sitter.so, this function is related to the Parser
public func cjtsParserNew(): CPointer<Unit> {
	var parserNewRes = CPointer<Unit>()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_parser_new") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<()->CPointer<Unit>>(cjFunc)
        parserNewRes = unsafe { f() }
    }
    return parserNewRes
}

// load ts_parser_delete in libtree_sitter.so, this function is related to the Parser
public func cjtsParserDelete(parser: CPointer<Unit>): Unit {
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_parser_delete") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(CPointer<Unit>)->Unit>(cjFunc)
        unsafe { f(parser) }
    }
}

// load ts_parser_set_language in libtree_sitter.so, this function is related to the Parser
public func cjtsParserSetLanguage(parser: CPointer<Unit>, language: CPointer<Unit>): Bool {
    var parserSetLanguageRes: Bool = false
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_parser_set_language") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(CPointer<Unit>, CPointer<Unit>)->Bool>(cjFunc)
        parserSetLanguageRes = unsafe { f(parser, language) }
    }
    return parserSetLanguageRes
}

// load ts_parser_parse_string in libtree_sitter.so, this function is related to the Parser
public func cjtsParserParseString(parser: CPointer<Unit>, old_tree: CPointer<Unit>, string: CString, length: UInt32): CPointer<Unit> {
    var parserParserStringRes = CPointer<Unit>()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_parser_parse_string") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(CPointer<Unit>, CPointer<Unit>, CString, UInt32)->CPointer<Unit>>(cjFunc)
        parserParserStringRes = unsafe { f(parser, old_tree, string, length) }
    }
    return parserParserStringRes
}

// load ts_tree_root_node in libtree_sitter.so, this function is related to the Tree
public func cjtsTreeRootNode(tree: CPointer<Unit>): TSNode {
    var treeRootNodeRes = TSNode()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_tree_root_node") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(CPointer<Unit>)->TSNode>(cjFunc)
        treeRootNodeRes = unsafe { f(tree) }
    }
    return treeRootNodeRes
}

// load ts_tree_delete in libtree_sitter.so, this function is related to the Tree
public func cjtsTreeDelete(tree: CPointer<Unit>): Unit {
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_tree_delete") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(CPointer<Unit>)->Unit>(cjFunc)
        unsafe { f(tree) }
    }
}

// load ts_tree_edit in libtree_sitter.so, this function is related to the Tree
public func cjtsTreeEdit(tree: CPointer<Unit>, inputEdit: TSInputEdit): Unit {
    var pInputEdit = inputEdit
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_tree_edit") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(CPointer<Unit>, CPointer<TSInputEdit>)->Unit>(cjFunc)
        unsafe { f(tree, inout pInputEdit) }
    }
}

// load ts_tree_copy in libtree_sitter.so, this function is related to the Tree
public func cjtsTreeCopy(tree: CPointer<Unit>): CPointer<Unit> {
    var treeCopyRes = CPointer<Unit>()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_tree_copy") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(CPointer<Unit>)->CPointer<Unit>>(cjFunc)
        treeCopyRes = unsafe { f(tree) }
    }
    return treeCopyRes
}

// load ts_node_is_null in libtree_sitter.so, this function is related to the Node
public func cjtsNodeIsNull(node: TSNode): Bool {
    var nodeIsNUllRes = false
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_node_is_null") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode)->Bool>(cjFunc)
        nodeIsNUllRes = unsafe { f(node) }
    }
    return nodeIsNUllRes
}

// load ts_node_child_count in libtree_sitter.so, this function is related to the Node
public func cjtsNodeChildCount(node: TSNode): UInt32 {
    var nodeChildCountRes: UInt32 = 0
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_node_child_count") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode)->UInt32>(cjFunc)
        nodeChildCountRes = unsafe { f(node) }
    }
    return nodeChildCountRes
}

// load ts_node_child in libtree_sitter.so, this function is related to the Node
public func cjtsNodeChild(node: TSNode, child_index: UInt32): TSNode {
    var nodeChildRes = TSNode()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_node_child") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode, UInt32)->TSNode>(cjFunc)
        nodeChildRes = unsafe { f(node, child_index) }
    }
    return nodeChildRes
}

// load ts_node_child in libtree_sitter.so, this function is related to the Node
public func cjtsNodeStartByte(node: TSNode): UInt32 {
    var nodeStartByteRes: UInt32 = 0
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_node_start_byte") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode)->UInt32>(cjFunc)
        nodeStartByteRes = unsafe { f(node) }
    }
    return nodeStartByteRes
}

// load ts_node_end_byte in libtree_sitter.so, this function is related to the Node
public func cjtsNodeEndByte(node: TSNode): UInt32 {
    var nodeEndByteRes: UInt32 = 0
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_node_end_byte") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode)->UInt32>(cjFunc)
        nodeEndByteRes = unsafe { f(node) }
    }
    return nodeEndByteRes
}

// load ts_node_type in libtree_sitter.so, this function is related to the Node
public func cjtsNodeType(node: TSNode): String {
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_node_type") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode)->CString>(cjFunc)
        let nodeTypeRes = unsafe { f(node) }
        return nodeTypeRes.toString()
    }
    return "Error"
}

// load ts_node_has_error in libtree_sitter.so, this function is related to the Node
public func cjtsNodeHasError(node: TSNode): Bool {
    var nodeHasErrorRes = false
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_node_has_error") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode)->Bool>(cjFunc)
        nodeHasErrorRes = unsafe { f(node) }
    }
    return nodeHasErrorRes
}

// load ts_node_is_missing in libtree_sitter.so, this function is related to the Node
public func cjtsNodeIsMissing(node: TSNode): Bool {
    var nodeIsMissingRes = false
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_node_is_missing") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode)->Bool>(cjFunc)
        nodeIsMissingRes = unsafe { f(node) }
    }
    return nodeIsMissingRes
}

// load ts_tree_cursor_new in libtree_sitter.so, this function is related to the TreeCursor
public func cjtsTreeCursorNew(node: TSNode): TSTreeCursor {
    var treeCursorNewRes = TSTreeCursor()
    unsafe { dlerror() }
    let symname = unsafe { LibC.mallocCString("ts_tree_cursor_new") }
    var cjFunc = findFunc(1, symname)
    unsafe { LibC.free(symname) }
    if (!cjFunc.isNull()) {
        let f = CFunc<(TSNode)->TSTreeCursor>(cjFunc)
        treeCursorNewRes = unsafe { f(node) }
    }
    return treeCursorNewRes
}
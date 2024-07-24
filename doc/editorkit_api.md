### 1.1 editorKit 包

#### 1.1.1 介绍

editorKit包用于提供编辑器相关的 UI 组件，用于设置编辑器高度、宽度、字体大小、高亮主题、缩进长度、语言、编辑器文本等相关功能。

#### 1.1.2 主要接口

##### 1.1.2.1 EditorKit

```
public class EditorKitController {

    /*
     * editorKitController initialize
     */
    public EditorKitController(
        private var width!: Float64,
        private var height!: Float64,
        private var language!: LANGUAGETYPE = LANGUAGETYPE.C,
        private var text!: String = "",
        private var fontSize!: Int64 = 13,
        private var theme!: ColorScheme = ColorSchemeBuilder.default().build(),
        private var tabLen!: Int64 = 4,
    ) {}
    
    /*
     * set editorKit language and text
     *
     * @param { LANGUAGETYPE } language    editorKit language
     * @param { String } text     editorKit text
     */
    public func setLanguageAndText(language: LANGUAGETYPE, text: String) {}
    
    /*
     * set editorKit text
     *
     * @param { String } text     editorKit text
     */
    public func setText(text: String):Unit {}
    
     /*
     * insert text on cursor offset
     *
     * @param { String } str    text
     * @param { Option<Int64> } offset   光标相对插入位置的移动距离（向后），默认光标出现在插入结束的位置
     */
    public func insertTextOnCursor(str: String, offset!: Option<Int64> = None): Unit {}
    
    /*
     * set editorKit tab
     *
     * @param { Int64 } tabLen    editorKit tab
     */
    public func setTabLen(tabLen: Int64): Unit {}
    
    /*
     * set editorKit fontSize
     *
     * @param { Int64 } fontSize    editorKit font size
     */
    public func setFontSize(fontSize: Int64): Unit {}
    
    /*
     * set editorKit theme
     *
     * @param { ColorScheme } theme    editorKit theme
     */
    public func setTheme(theme: ColorScheme): Unit {}
    
    /*
     * set editorKit width
     *
     * @param { Float64 } width   editorKit width
     */
    public func setWidth(width: Float64): Unit {}
    
    /*
     * set editorKit height
     *
     * @param { Float64 } height    editorKit height
     */
    public func setHeight(height: Float64): Unit {}
    
    /*
     * get editorKit text
     *
     * @return { String } 
     */
    public func getText(): String {}
    
}

public class EditorKit {
    /*
     * build
     */
    public func build() {
        ...
    }
}

/*
 * 记录代码编辑器内文本信息（起始位置，具体内容）
 */
public class LineInfo {
    /*
     * 构造方法，初始化行起始位置
     */
    public init(start: Int64) {
        this.start = start
    }
  
    /*
     * 设置行具体内容
     */
    public func setValue(value: String) {
        this.value = value
    }
    
    /*
     * 设置当前行在编辑器中真实占用行数
     */
    public func setLineNo(num: Int64) {
        this.lineNo = num
    }
    
    /*
     * 设置当前行距离编辑器顶部距离
     */
    public func setHeight(num: Float64) {
        this.height = num
    }
  
    /*
     * 获取行起始位置
     */
    public func getStart() {
        this.start
    }
  
    /*
     * 获取行起始具体内容
     */
    public func getValue() {
        this.value
    }
    
    /*
     * 获取当前行在编辑器中真实占用行数
     */
    public func getLineNo() {
        this.lineNo
    }
    
    /*
     * 获取当前行距离编辑器顶部距离
     */
    public func getHeight() {
        this.height
    }
    
}
```

##### 1.1.2.2 枚举类型 LANGUAGETYPE

```
public enum LANGUAGETYPE {
    | C
    | CANGJIE
    | GO
    | JAVA
    | KOTLIN
    | SWIFT
    | PYTHON
    | PYTHON3
    | RUST
    | JAVASCRIPT
    | TYPESCRIPT
    | CSHARP
    | CPP
    | PHP
    | RUBY
    | SQL
    | DART
    | SCALA
    | ERLANG
    | ELIXIR
    | LUA
    | RACKET
    | OBJECTIVEC
    | OBJECTIVECPP
    | HASKELL
    | BASH
    | HTML
    | PERL
    | R
    | OTHERS
}

public func convertLanguage(language: LANGUAGETYPE): String {
    match(language) {
        case LANGUAGETYPE.C => "C"
        case LANGUAGETYPE.CANGJIE => "Cangjie"
        case LANGUAGETYPE.GO => "Go"
        case LANGUAGETYPE.JAVA => "Java"
        case LANGUAGETYPE.KOTLIN => "Kotlin"
        case LANGUAGETYPE.SWIFT => "Swift"
        case LANGUAGETYPE.PYTHON => "Python"
        case LANGUAGETYPE.PYTHON3 => "Python3"
        case LANGUAGETYPE.RUST => "Rust"
        case LANGUAGETYPE.JAVASCRIPT => "JavaScript"
        case LANGUAGETYPE.TYPESCRIPT => "TypeScript"
        case LANGUAGETYPE.CSHARP => "C#"
        case LANGUAGETYPE.CPP => "C++"
        case LANGUAGETYPE.PHP => "Php"
        case LANGUAGETYPE.RUBY => "Ruby"
        case LANGUAGETYPE.SQL => "Sql"
        case LANGUAGETYPE.DART => "Dart"
        case LANGUAGETYPE.SCALA => "Scala"
        case LANGUAGETYPE.ERLANG => "Erlang"
        case LANGUAGETYPE.ELIXIR => "Elixir"
        case LANGUAGETYPE.LUA => "Lua"
        case LANGUAGETYPE.RACKET => "Racket"
        case LANGUAGETYPE.OBJECTIVEC => "Objc"
        case LANGUAGETYPE.OBJECTIVECPP => "Objcpp"
        case LANGUAGETYPE.HASKELL => "Haskell"
        case LANGUAGETYPE.BASH => "Bash"
        case LANGUAGETYPE.HTML => "Html"
        case LANGUAGETYPE.PERL => "Perl"
        case LANGUAGETYPE.R => "r"
        case LANGUAGETYPE.OTHERS => "Others"
    }
}
```

##### 1.1.2.3 WordsManager

```
public class WordsManager {
    /*
     * 构造方法
     */
    public init()
   
    /*
     * 获取符合用户输入前缀的补全项
     * 
     * 参数 String - 用户输入前缀
     * 返回值 HashSet<String> - 符合用户输入前缀的补全项集合
     */
    public func getFilter(suffix:String) : HashSet<String>
    
    /*
     * 更新lineMap中全文token信息
     * 
     * 参数 ArrayList<LineInfo> - 全文行信息
     */
    public func processAllLines(lines: ArrayList<LineInfo>)
    
    /*
     * 更新lineMap中变更行token信息
     * 
     * 参数 Int64 - 变更行行号
     * 参数 String - 变更行文本
     */
    public func processLine(lineNumber: Int64, lineText: String)
}
```

##### 1.1.2.4 ColorScheme

```
public class ColorScheme {
    /*
     * 构造方法
     */
    public ColorScheme(
        public let textColor!: Color,
        public let cursorColor!: Color,
        public let backgroundColor!: Color,
        public let gutterColor!: Color,
        public let gutterDividerColor!: Color,
        public let gutterCurrentLineNumberColor!: Color,
        public let gutterTextColor!: Color,
        public let selectedLineColor!: Color,
        public let selectionColor!: Color,
        public let suggestionQueryColor!: Color,
        public let findResultBackgroundColor!: Color,
        public let delimiterBackgroundColor!: Color,
        public let numberColor!: Color,
        public let operatorColor!: Color,
        public let keywordColor!: Color,
        public let typeColor!: Color,
        public let langConstColor!: Color,
        public let preprocessorColor!: Color,
        public let variableColor!: Color,
        public let methodColor!: Color,
        public let stringColor!: Color,
        public let commentColor!: Color,
        public let tagColor!: Color,
        public let tagNameColor!: Color,
        public let attrNameColor!: Color,
        public let attrValueColor!: Color,
        public let entityRefColor!: Color
    )
   
    /*
     * 获取该ColorScheme的ColorSchemeBuilder实例
     * 
     * 返回值 ColorSchemeBuilder - 该ColorScheme的ColorSchemeBuilder实例
     */
    public func copy(): ColorSchemeBuilder
    
}

/*
 * 提供9种主题模板
 */
public let DARCULA
public let MONOKAI
public let OBSIDIAN
public let LADIES_NIGHT
public let TOMORROW_NIGHT
public let VISUAL_STUDIO
public let INTELLIJ_LIGHT
public let SOLARIZED_LIGHT
public let ECLIPSE

public class ColorSchemeBuilder {
	/*
     * 构造方法
     */
	public ColorSchemeBuilder(
        private var _textColor: Color,
        private var _cursorColor: Color,
        private var _backgroundColor: Color,
        private var _gutterColor: Color,
        private var _gutterDividerColor: Color,
        private var _gutterCurrentLineNumberColor: Color,
        private var _gutterTextColor: Color,
        private var _selectedLineColor: Color,
        private var _selectionColor: Color,
        private var _suggestionQueryColor: Color,
        private var _findResultBackgroundColor: Color,
        private var _delimiterBackgroundColor: Color,
        private var _numberColor: Color,
        private var _operatorColor: Color,
        private var _keywordColor: Color,
        private var _typeColor: Color,
        private var _langConstColor: Color,
        private var _preprocessorColor: Color,
        private var _variableColor: Color,
        private var _methodColor: Color,
        private var _stringColor: Color,
        private var _commentColor: Color,
        private var _tagColor: Color,
        private var _tagNameColor: Color,
        private var _attrNameColor: Color,
        private var _attrValueColor: Color,
        private var _entityRefColor: Color
    )
    
    /*
     * 构造方法
     */
    public init(colorScheme: ColorScheme)
    
    /*
     * 获取默认主题DARCULA的ColorSchemeBuilder实例
     *
     * 返回值：ColorSchemeBuilder - 默认主题DARCULA的ColorSchemeBuilder实例
     */
    public static func default(): ColorSchemeBuilder
    
    /*
     * 获取该ColorSchemeBuilder的ColorScheme实例
     *
     * 返回值：ColorScheme - 该ColorSchemeBuilder的ColorScheme实例
     */
    public func build(): ColorScheme
    
    /*
     * 自定义TextColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setTextColor(color: Color): This

    /*
     * 自定义CursorColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setCursorColor(color: Color): This
    
	/*
     * 自定义BackgroundColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setBackgroundColor(color: Color): This
    
    /*
     * 自定义GutterColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setGutterColor(color: Color): This
    
    /*
     * 自定义GutterDividerColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setGutterDividerColor(color: Color): This
    
    /*
     * 自定义GutterCurrentLineNumberColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setGutterCurrentLineNumberColor(color: Color): This
    
    /*
     * 自定义GutterTextColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setGutterTextColor(color: Color): This
    
    /*
     * 自定义SelectedLineColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setSelectedLineColor(color: Color): This
    
    /*
     * 自定义SelectionColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setSelectionColor(color: Color): This
    
    /*
     * 自定义SuggestionQueryColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setSuggestionQueryColor(color: Color): This
    
    /*
     * 自定义FindResultBackgroundColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setFindResultBackgroundColor(color: Color): This
    
    /*
     * 自定义DelimiterBackgroundColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setDelimiterBackgroundColor(color: Color): This
    
    /*
     * 自定义NumberColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setNumberColor(color: Color): This
    
    /*
     * 自定义OperatorColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setOperatorColor(color: Color): This
    
    /*
     * 自定义KeywordColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setKeywordColor(color: Color): This
    
    /*
     * 自定义TypeColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setTypeColor(color: Color): This
    
    /*
     * 自定义LangConstColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setLangConstColor(color: Color): This
    
    /*
     * 自定义PreprocessorColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setPreprocessorColor(color: Color): This
    
    /*
     * 自定义VariableColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setVariableColor(color: Color): This
    
    /*
     * 自定义MethodColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setMethodColor(color: Color): This
    
    /*
     * 自定义StringColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setStringColor(color: Color): This
    
    /*
     * 自定义CommentColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setCommentColor(color: Color): This
    
    /*
     * 自定义TagColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setTagColor(color: Color): This
    
    /*
     * 自定义TagNameColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setTagNameColor(color: Color): This
    
    /*
     * 自定义AttrNameColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setAttrNameColor(color: Color): This
    
    /*
     * 自定义AttrValueColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setAttrValueColor(color: Color): This
    
    /*
     * 自定义EntityRefColor值
     *
     * 返回值：ColorSchemeBuilder - ColorSchemeBuilder实例
     */
    public func setEntityRefColor(color: Color): This
}
```

#### 1.1.3 示例

##### 1.1.3.1 editorKit库实例

以下是使用editorKit 库的一个实例，可以展示代码，以及更改属性（高度，宽度，字体大小，语言，模板，高亮主题）的一种方法。

```
package ohos_app_cangjie_entry

import ohos.base.*
import ohos.component.*
import ohos.state_manage.*
import ohos.state_macro_manage.*
import std.collection.*
import editorkit.editor_kit.*
import editorkit.editor_kit.editorKitUtils.*
import editorkit.editor_kit.utils.*

@Entry
@Component
class MyView {
    var height: Float64 = 300.0

    var width: Float64 = 380.0

    var language: LANGUAGETYPE = LANGUAGETYPE.C

    var fontSize: Int64 = 13

    var tabLen: Int64 = 4
    
    var themeName = "DARCULA"
    var theme: ColorScheme = DARCULA
    
    var themeName2 = "new_MONOKAI"
    var theme2: ColorScheme = ColorScheme(
                                textColor : Color(0xF8F8F8),
                                cursorColor : Color(0xBBBBBB),
                                backgroundColor : Color(0x272823),
                                gutterColor : Color(0x272823),
                                gutterDividerColor : Color(0x5B5A4F),
                                gutterCurrentLineNumberColor : Color(0xC8BBAC),
                                gutterTextColor : Color(0x5B5A4F),
                                selectedLineColor : Color(0x34352D),
                                selectionColor : Color(0x666666),
                                suggestionQueryColor : Color(0x7CE0F3),
                                findResultBackgroundColor : Color(0x5F5E5A),
                                delimiterBackgroundColor : Color(0x5F5E5A),
                                numberColor : Color(0xBB8FF8),
                                operatorColor : Color(0xF8F8F2),
                                keywordColor : Color(0xEB347E),
                                typeColor : Color(0x7FD0E4),
                                langConstColor : Color(0xEB347E),
                                preprocessorColor : Color(0xEB347E),
                                variableColor : Color(0x7FD0E4),
                                methodColor : Color(0xB6E951),
                                stringColor : Color(0xEBE48C),
                                commentColor : Color(0x89826D),
                                tagColor : Color(0xF8F8F8),
                                tagNameColor : Color(0xEB347E),
                                attrNameColor : Color(0xB6E951),
                                attrValueColor : Color(0xEBE48C),
                                entityRefColor : Color(0xBB8FF8)
                            )

    var themeName3 = "OBSIDIAN"
    var theme4: ColorScheme = OBSIDIAN

    var themeName4 = "LADIES_NIGHT"
    var theme5: ColorScheme = LADIES_NIGHT
    
    var themeName5 = "CUSTOM"
    var theme11: ColorScheme = DARCULA.copy().setBackgroundColor(Color(0xFF0000)).build()

    var text: String = """
/**
 * Note: The returned array must be malloced, assume caller calls free().
 */
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}"""

    func getTemplate(language: LANGUAGETYPE): String {
        match (language) {
            case LANGUAGETYPE.C => return """
/**
 * Note: The returned array must be malloced, assume caller calls free().
 */
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}"""
            case LANGUAGETYPE.CANGJIE => return """
class Solution {
    public func twoSum(nums: ArrayList<Int64>, target: Int64): ArrayList<Int64> {

    }
}"""
            case LANGUAGETYPE.GO => return """
func twoSum(nums []int, target int) []int {

}"""
            case LANGUAGETYPE.JAVA => return """
class Solution {
    public int[] twoSum(int[] nums, int target) {

    }
}"""
            case LANGUAGETYPE.KOTLIN => return """
class Solution {
    fun twoSum(nums: IntArray, target: Int): IntArray {

    }
}"""
            case LANGUAGETYPE.SWIFT => return """
class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {

    }
}"""
            case LANGUAGETYPE.PYTHON => return """
class Solution(object):
    def twoSum(self, nums, target):
        \"\"\"
        :type nums: List[int]
        :type target: int
        :rtype: List[int]
        \"\"\""""
            case LANGUAGETYPE.PYTHON3 => return """
class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:"""
            case LANGUAGETYPE.RUST => return """
impl Solution {
   pub fn two_sum(nums: Vec<i32>, target: i32) -> Vec<i32> {

   }
}"""
            case LANGUAGETYPE.JAVASCRIPT => return """
/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var twoSum = function(nums, target) {

};"""
            case LANGUAGETYPE.TYPESCRIPT => return """
function twoSum(nums: number[], target: number): number[] {

};"""
            case LANGUAGETYPE.CSHARP => return """
public class Solution {
    public int[] TwoSum(int[] nums, int target) {

    }
}"""
            case LANGUAGETYPE.CPP => return """
class Solution {
public:
    vector<int> twoSum(vector<int>& nums, int target) {

    }
};"""
            case LANGUAGETYPE.PHP => """
<?php

class Solution {

    /**
     * @param Integer[] $nums
     * @param Integer $target
     * @return Integer[]
     */
    function twoSum($nums, $target) {

    }
}
?>"""
            case LANGUAGETYPE.RUBY => """
# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)

end"""
            case LANGUAGETYPE.SQL => """
-- 如果test数据库不存在，就创建test数据库：
CREATE DATABASE IF NOT EXISTS test;

-- 切换到test数据库
USE test;

-- 删除classes表和students表（如果存在）：
DROP TABLE IF EXISTS classes;
DROP TABLE IF EXISTS students;

-- 创建classes表：
CREATE TABLE classes (
id BIGINT NOT NULL AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 创建students表：
CREATE TABLE students (
id BIGINT NOT NULL AUTO_INCREMENT,
class_id BIGINT NOT NULL,
name VARCHAR(100) NOT NULL,
gender VARCHAR(1) NOT NULL,
score INT NOT NULL,
PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 插入classes记录：
INSERT INTO classes(id, name) VALUES (1, '一班');
INSERT INTO classes(id, name) VALUES (2, '二班');
INSERT INTO classes(id, name) VALUES (3, '三班');
INSERT INTO classes(id, name) VALUES (4, '四班');

-- 插入students记录：
INSERT INTO students (id, class_id, name, gender, score) VALUES (1, 1, '小明', 'M', 90);
INSERT INTO students (id, class_id, name, gender, score) VALUES (2, 1, '小红', 'F', 95);
INSERT INTO students (id, class_id, name, gender, score) VALUES (3, 1, '小军', 'M', 88);
INSERT INTO students (id, class_id, name, gender, score) VALUES (4, 1, '小米', 'F', 73);
INSERT INTO students (id, class_id, name, gender, score) VALUES (5, 2, '小白', 'F', 81);
INSERT INTO students (id, class_id, name, gender, score) VALUES (6, 2, '小兵', 'M', 55);
INSERT INTO students (id, class_id, name, gender, score) VALUES (7, 2, '小林', 'M', 85);
INSERT INTO students (id, class_id, name, gender, score) VALUES (8, 3, '小新', 'F', 91);
INSERT INTO students (id, class_id, name, gender, score) VALUES (9, 3, '小王', 'M', 89);
INSERT INTO students (id, class_id, name, gender, score) VALUES (10, 3, '小丽', 'F', 85);

-- OK:
SELECT 'ok' as 'result:';"""
            case LANGUAGETYPE.DART => """
class Solution {
  List<int> twoSum(List<int> nums, int target) {

  }
}"""
            case LANGUAGETYPE.SCALA => """
object Solution {
    def twoSum(nums: Array[Int], target: Int): Array[Int] = {

    }
}"""
            case LANGUAGETYPE.ERLANG => """
-spec two_sum(Nums :: [integer()], Target :: integer()) -> [integer()].
two_sum(Nums, Target) ->
  ."""
            case LANGUAGETYPE.ELIXIR => """
defmodule Solution do
  @spec two_sum(nums :: [integer], target :: integer) :: [integer]
  def two_sum(nums, target) do

  end
end"""
            case LANGUAGETYPE.LUA => """
functionTable = {}
testString = "atad atad atad"

function a(param)
    print("hello " .. param)
end

functionTable[1] = "a"

load(functionTable[1].."(testString)")()"""
            case LANGUAGETYPE.RACKET => return """
(define/contract (two-sum nums target)
  (-> (listof exact-integer?) exact-integer? (listof exact-integer?))
  )"""
            case LANGUAGETYPE.OBJECTIVEC => return """
#import <Foundation/Foundation.h>

int main(int argc, char *argv[]) {

    @autoreleasepool {
        NSLog(@"Hello World!");
    }

   return 0;
}"""
            case LANGUAGETYPE.OBJECTIVECPP => return """
#include <vector>

@interface MyClass : NSObject
@property (nonatomic, strong) NSString *name;
@end

@implementation MyClass {
    std::vector<int> _number;
}

- (void)doSomething {
    NSLog(@"Hello, %@, self.name);
    _numbers.push_back(42);
}
@end"""
            case LANGUAGETYPE.HASKELL => return """
roots :: (Float, Float, Float) -> (Float, Float)
roots (a,b,c) = (x1, x2) where
   x1 = e + sqrt d / (2 * a)
   x2 = e - sqrt d / (2 * a)
   d = b * b - 4 * a * c
   e = - b / (2 * a)
main = do
   putStrLn "The roots of our Polynomial equation are:"
   print (roots(1,-8,6))"""
            case LANGUAGETYPE.BASH => return """
#!/bin/bash

echo "Enter username"
read username
echo "Enter password"
read password

if [[ ( $username == "admin" && $password == "secret" ) ]]; then
echo "valid user"
else
echo "invalid user"
fi"""
            case LANGUAGETYPE.HTML => return """
<!DOCTYPE html>
<html>
<head>
<style>
img {
  width: 100%;
}
</style>
</head>
<body>

<img src="html5.gif" alt="HTML5 图标" width="128" height="128">

<img src="html5.gif" alt="HTML5 图标" style="width:128px;height:128px;">

</body>
</html>"""
            case LANGUAGETYPE.PERL => return """
#!/usr/bin/perl
$age = 25;             # An integer assignment
$name = "John Paul";   # A string
$salary = 1445.50;     # A floating point
print "Age = $age\n";
print "Name = $name\n";
print "Salary = $salary\n";
12345678"""
            case LANGUAGETYPE.R => return """
table = data.frame(
    姓名 = c("张三", "李四"),
    工号 = c("001","002"),
    月薪 = c(1000, 2000)
)
# 获取数据结构
str(table)"""
            case LANGUAGETYPE.OTHERS => return """
others
others"""
        }
    }

    var editorKitController: EditorKitController = EditorKitController(width: width, height: height, language: language, text: text, theme: theme)
    let tabLenArray = [2, 4, 8]
    let languageArray = [LANGUAGETYPE.C, LANGUAGETYPE.CANGJIE, LANGUAGETYPE.GO, LANGUAGETYPE.JAVA, LANGUAGETYPE.KOTLIN,
        LANGUAGETYPE.SWIFT, LANGUAGETYPE.PYTHON, LANGUAGETYPE.PYTHON3, LANGUAGETYPE.RUST, LANGUAGETYPE.JAVASCRIPT,
        LANGUAGETYPE.TYPESCRIPT, LANGUAGETYPE.CSHARP, LANGUAGETYPE.CPP, LANGUAGETYPE.PHP, LANGUAGETYPE.RUBY, LANGUAGETYPE.SQL,
        LANGUAGETYPE.DART, LANGUAGETYPE.SCALA, LANGUAGETYPE.ERLANG, LANGUAGETYPE.ELIXIR, LANGUAGETYPE.LUA, LANGUAGETYPE.RACKET,
        LANGUAGETYPE.OBJECTIVEC, LANGUAGETYPE.OBJECTIVECPP, LANGUAGETYPE.HASKELL, LANGUAGETYPE.BASH, LANGUAGETYPE.HTML,
        LANGUAGETYPE.PERL, LANGUAGETYPE.R, LANGUAGETYPE.OTHERS]
    let fontSizeArray = [12, 13, 14, 15, 16, 18, 20]
    let themeNameArray = [themeName, themeName2, themeName11, themeName3, themeName4, themeName5]
    let textArray = ["text 1","thiewanfia", "china", "this is a luanma", "oh my god", "finish?"]
    
    func render() {
        Column() {
            // 调用editorKit组件，并给属性赋初始值。
            EditorKit(
                editorKitController: editorKitController,
            )

            Column(){
                Text("光标位置插入文本")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap)) {
                    ForEach(externalKeyboardText, itemGeneratorFunc: {item: String, idx: Int64 =>
                        Button(item)
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .height(25)
                            .width(55)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ =>
                                editorKitController.insertTextOnCursor(item, offset: 1)
                            })
                    })
                }
            }.borderWidth(2.vp)

            Column(){
                Text("高度")
                   .fontSize(16)
                   .backgroundColor(Color.GRAY)
                Flex(FlexParams(wrap: FlexWrap.Wrap)) {
                    Button("300vp")
                        .shape(ShapeType.Capsule)
                        .stateEffect(true)
                        .width(120)
                        .height(25)
                        .backgroundColor(0x317aff)
                        .fontSize(16.fp)
                        .onClick({ =>
                            editorKitController.setHeight(300.0)
                        })
                    Button("600vp")
                        .shape(ShapeType.Capsule)
                        .stateEffect(true)
                        .width(120)
                        .height(25)
                        .backgroundColor(0x317aff)
                        .fontSize(16.fp)
                        .onClick({ =>
                            editorKitController.setHeight(600.0)
                        })
                }
            }.borderWidth(2.vp)

            //测试切换主题接口，设置主题接口
            Column(){
                Text("切换主题")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap)) {
                    ForEach(themeNameArray, itemGeneratorFunc: {item: String, idx: Int64 =>
                        Button(item)
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .height(25)
                            .width(110)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ =>
                                let colorScheme = themeMap.get(item)
                                if (let Some(color) <- colorScheme) {
                                    editorKitController.setTheme(color)
                                }
                            })
                    })
                }
            }.borderWidth(2.vp)

            // 测试切换语言接口 设置语言接口
            Column(){
                Text("切换文本")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(wrap: FlexWrap.Wrap)) {
                    ForEach(textArray, itemGeneratorFunc: {item: String, idx: Int64 =>
                        Button(idx.toString())
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .width(50)
                            .height(25)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ =>
                                editorKitController.setText(item)
                            })
                    })
                }
            }.borderWidth(2.vp)

            // 测试切换字体大小接口，设置字体接口
            Column(){
                Text("切换字体")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap)) {
                    ForEach(fontSizeArray, itemGeneratorFunc: {item: Int64, idx: Int64 =>
                        Button(item.toString())
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .width(50)
                            .height(25)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ =>
                                editorKitController.setFontSize(item)
                            })
                    })
                }
            }.borderWidth(2.vp)

            //测试切换缩进长度，设置tab接口
            Column(){
                Text("切换缩进长度")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(alignItems: ItemAlign.Center, wrap: FlexWrap.Wrap)) {
                    ForEach(tabLenArray, itemGeneratorFunc: {item: Int64, idx: Int64 =>
                        Button(item.toString())
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .height(25)
                            .backgroundColor(0x317aff)
                            .fontSize(14.fp)
                            .onClick({ =>
                                editorKitController.setTabLen(item)
                            })
                    })
                }
            }.borderWidth(2.vp)

            // 测试切换语言接口 设置语言接口
            Column(){
                Text("切换语言")
                    .fontSize(16)
                    .backgroundColor(Color.GRAY)
                Flex(FlexParams(wrap: FlexWrap.Wrap)) {
                    ForEach(languageArray, itemGeneratorFunc: {item: LANGUAGETYPE, idx: Int64 =>
                        Button(convertLanguage(item))
                            .shape(ShapeType.Capsule)
                            .stateEffect(true)
                            .width(90)
                            .height(25)
                            .backgroundColor(0x317aff)
                            .fontSize(16.fp)
                            .onClick({evt =>
                                editorKitController.setLanguageAndText(item, getTemplate(item))
                            })
                    })
                }
            }.borderWidth(2.vp)
        }
    }
}

```

##### 1.1.3.2 自动补全的token更新及补全项过滤

```
from editorkit import editor_kit.editorKitUtils.*
from std import collection.*

main() {
	var spanValue: String = """
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {}
"""
	var wordsManager = WordsManager()
	var lineInfo = LineInfo(0)
	lineInfo.setValue("int* twoSum(int* nums, int numsSize, int target, int* returnSize) {}")
	var lines = ArrayList<LineInfo>()
	lines.append(lineInfo)
	wordsManager.processAllLines(lines)
	var suffix = "t"
	var completeList: HashSet<String> = wordsManager.getFilter(suffix)
	println("completeList size is ${completeList.size}")
}
```

运行结果如下：

```
completeList size is 2
```

### 1.2 editor_kit.widget包

#### 1.2.1 介绍

editor_kit.widget提供代码高亮相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.2.2 主要接口

##### 1.2.2.1 SyntaxHighlightEditText

```
public class SyntaxHighlightEditText {
    /*
     * 构造方法
     */
    public init()
   
    /*
     * 词法分析，并刷新代码高亮颜色
     * 
     * 参数 String - 代码上下文
     * 参数 String - 编程语言名称
     * 参数 ColorScheme - 高亮主题
     * 参数 Length - 需要设置的字体
     * 参数 RichEditorController - 提供颜色更新的UI组件
     * 参数 lineRange - 触发位置所在行的起始、结束位置
     */
    public func syntaxHighlight(spanValue: String, languageName: String, themeName: ColorScheme, fontSize: Length, controller: RichEditorController, lineRange: (Int64, Int64))
}
```

##### 1.2.2.2 AutoCompletePlugin

```
public class AutoCompletePlugin {
    /*
     * 构造方法
     */
    public init()
   
    /*
     * 自动补全分析，更新lineMap中存储的全文token，返回符合用户输入前缀的补全项
     * 
     * 参数 Bool - 控制是否进行补全项过滤
     * 参数 String - 全文代码
     * 参数 String - 用户设置的编程语言
     * 参数 Int64 - 补全分析对应的行起始偏移量
     * 参数 Int64 - 补全分析对应的行末尾偏移量
     * 参数 String - 用户输入前缀
     * 参数 ArrayList<LineInfo> - 全文行信息
     * 参数 Int64 - 变更行行号
     * 返回值 HashSet<String> - 符合用户输入前缀的补全项集合
     */
    public func autoComplete(valid: Bool, spanValue: String, languageName: String, lineStart: Int64, lineEnd: Int64,
                             suffix: String, lines: ArrayList<LineInfo>, lineNumber: Int64): HashSet<String>
}
```

#### 1.2.3 示例

##### 1.2.3.1 代码高亮解析及界面刷新

```
from editorkit import editor_kit.widget.*
from editorkit import editor_kit.utils.*
from editorkit import treesitter.*

main() {
	var editor: SyntaxHighlightEditText = SyntaxHighlightEditText()
	var controller: RichEditorController = RichEditorController()
	var spanValue: String = """
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}
""" 
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var languageName: String = "C"
	var themeName: ColorScheme = DARCULA
	var fontSize: Int64 = 16
	editor.syntaxHighlight(spanValue, languageName, themeName, fontSize.vp, controller, lineStart, lineEnd)
	// 需要连接手机查看高亮效果
}
```

##### 1.2.3.2 自动补全解析及获取补全项

```
from editorkit import editor_kit.widget.*
from editorkit import editor_kit.editorKitUtils.*

main() {
	var spanValue: String = """
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {}
"""
	var autoComplete = AutoCompletePlugin()
	var lineInfo = LineInfo(0)
	lineInfo.setValue("int* twoSum(int* nums, int numsSize, int target, int* returnSize) {}")
	var lines = ArrayList<LineInfo>()
	lines.append(lineInfo)
	var suffix = "t"
	var completeList = autoComplete.autoComplete(true, spanValue, "C"), 0, spanValue.size, suffix, lines, 0)
	println("completeList size is ${completeList.size}")
}
```

运行结果如下：

```
completeList size is 2
```

### 1.3 language_c.lexer包

#### 1.3.1 介绍

language_c.lexer提供c语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.3.2 主要接口

##### 1.3.2.1 CStyler

```
public class CStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行c语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult>
}
```

##### 1.3.2.2 CProcessor

```
public class CProcessor <: LanguageProcessor {
   /*
    * 获取C代码解析后的token列表
    *
    * 返回值: ArrayList<TokenInfo<CTOKEN>>
    */
	public func getTokenList(): ArrayList<TokenInfo<CTOKEN>>

   /*
    * 将node的C语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的C代码
    * 参数 node - C代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - C代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行C代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的C代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.3.3 示例

##### 1.3.3.1 c语言代码词法解析及归类

下面是c语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_c.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

}
""" 
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = CStyler("C").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 20
```

##### 1.3.3.2 获得c语言tokenlist列表

下面是获得c语言tokenlist列表的用例，代码如下：

```c
 from editorkit import language_c.lexer

 main() {
 	var codeTemplate: String = """
 int* twoSum(int* nums, int numsSize, int target, int* returnSize) {

 }
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	CProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = CProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.4 language_cj.lexer包

#### 1.4.1 介绍

language_cj.lexer提供仓颉语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.4.2 主要接口

##### 1.4.2.1 CJStyler

```
public class CJStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行cangjie语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.4.2.2 CangjieProcessor

```
public class CangjieProcessor <: LanguageProcessor {
       /*
        * 获取Cangjie代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<CJTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<CJTOKEN>>

   /*
    * 将node的Cangjie语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的Cangjie代码
    * 参数 node - Cangjie代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - Cangjie代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行Cangjie代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的Cangjie代码
    * 参数 oldTree - 代码语法树
    */
public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.4.3 示例

##### 1.4.3.1 cangjie语言代码词法解析及归类

下面是仓颉语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_cj.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
    public func twoSum(nums: ArrayList<Int64>, target: Int64): ArrayList<Int64> {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = CJStyler("Cangjie").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 26
```

##### 1.4.3.2 获得cangjie语言tokenlist列表

下面是获得cangjie语言tokenlist列表的用例，代码如下：

```
from editorkit import language_cj.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
    public func twoSum(nums: ArrayList<Int64>, target: Int64): ArrayList<Int64> {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	CangjieProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = CangjieProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.5 language_go.lexer包

#### 1.5.1 介绍

language_go.lexer提供go语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.5.2 主要接口

##### 1.5.2.1 GoStyler

```
public class GoStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行go语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.5.2.2 GoProcessor

```
public class GoProcessor <: LanguageProcessor {
       /*
        * 获取go代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<GOTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<GOTOKEN>>

   /*
    * 将node的go语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的go代码
    * 参数 node - go代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - go代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行go代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的go代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.5.3 示例

##### 1.5.3.1 go语言代码词法解析及归类

下面是go语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_go.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
func twoSum(nums []int, target int) []int {

}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = GoStyler("Go").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 16
```

##### 1.5.3.2 获得go语言tokenlist列表

下面是获得go语言tokenlist列表的用例，代码如下：

```
from editorkit import language_go.lexer

 main() {
 	var codeTemplate: String = """
func twoSum(nums []int, target int) []int {

}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	GoProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = GoProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.6 language_java.lexer包

#### 1.6.1 介绍

language_java.lexer提供java语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.6.2 主要接口

##### 1.6.2.1 JavaStyler

```
public class JavaStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行java语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.6.2.2 JavaProcessor

```
public class JavaProcessor <: LanguageProcessor {
       /*
        * 获取java代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<JAVATOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<JAVATOKEN>>

   /*
    * 将node的java语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的java代码
    * 参数 node - java代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - java代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行java代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的java代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.6.3 示例

##### 1.6.3.1 java语言代码词法解析及归类

下面是java语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_java.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
    public int[] twoSum(int[] nums, int target) {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = JavaStyler("Java").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 21
```

##### 1.6.3.2 获得java语言tokenlist列表

下面是获得java语言tokenlist列表的用例，代码如下：

```
from editorkit import language_java.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
    public int[] twoSum(int[] nums, int target) {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	JavaProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = JavaProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.7 language_kotlin.lexer包

#### 1.7.1 介绍

language_kotlin.lexer提供kotlin语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.7.2 主要接口

##### 1.7.2.1 KotlinStyler

```
public class KotlinStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行kotlin语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.7.2.2 KotlinProcessor

```
public class KotlinProcessor <: LanguageProcessor {
       /*
        * 获取kotlin代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<KOTLINTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<KOTLINTOKEN>>

   /*
    * 将node的kotlin语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的kotlin代码
    * 参数 node - kotlin代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - kotlin代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行kotlin代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的kotlin代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.7.3 示例

##### 1.7.3.1 kotlin语言代码词法解析及归类

下面是kotlin语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_kotlin.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
    fun twoSum(nums: IntArray, target: Int): IntArray {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = KotlinStyler("Kotlin").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 19
```

##### 1.7.3.2 获得kotlin语言tokenlist列表

下面是获得kotlin语言tokenlist列表的用例，代码如下：

```
from editorkit import language_kotlin.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
    fun twoSum(nums: IntArray, target: Int): IntArray {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	KotlinProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = KotlinProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.8 language_swift.lexer包

#### 1.8.1 介绍

language_swift.lexer提供swift语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.8.2 主要接口

##### 1.8.2.1 SwiftStyler

```
public class SwiftStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行Swift语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.8.2.2 SwiftProcessor

```
public class SwiftProcessor <: LanguageProcessor {
       /*
        * 获取Swift代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<SWIFTTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<SWIFTTOKEN>>

   /*
    * 将node的swift语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的swift代码
    * 参数 node - swift代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - swift代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行swift代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的swift代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.8.3 示例

##### 1.8.3.1 swift语言代码词法解析及归类

下面是swift语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_swift.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = SwiftStyler("Swift").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 25
```

##### 1.8.3.2 获得swift语言tokenlist列表

下面是获得swift语言tokenlist列表的用例，代码如下：

```
from editorkit import language_swift.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	SwiftProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = SwiftProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.9 language_cpp.lexer包

#### 1.9.1 介绍

language_cpp.lexer提供cpp语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.9.2 主要接口

##### 1.9.2.1 CppStyler

```
public class CppStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行Cpp语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.9.2.2 CppProcessor

```
public class CppProcessor <: LanguageProcessor {
       /*
        * 获取Cpp代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<CPPTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<CPPTOKEN>>

   /*
    * 将node的cpp语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的cpp代码
    * 参数 node - cpp代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - cpp代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行cpp代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的cpp代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.9.3 示例

##### 1.9.3.1 cpp语言代码词法解析及归类

下面是cpp语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_cpp.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
public:
    vector<int> twoSum(vector<int>& nums, int target) {

    }
};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = SwiftStyler("C++").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 24
```

##### 1.9.3.2 获得cpp语言tokenlist列表

下面是获得cpp语言tokenlist列表的用例，代码如下：

```
from editorkit import language_cpp.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	cppProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = cppProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.10 language_csharp.lexer包

#### 1.10.1 介绍

language_csharp.lexer提供csharp语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.10.2 主要接口

##### 1.10.2.1 CSharpStyler

```
public class CSharpStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行Csharp语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.10.2.2 CSharpProcessor

```
public class CSharpProcessor <: LanguageProcessor {
       /*
        * 获取CSharp代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<CPPTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<CSHARPTOKEN>>

   /*
    * 将node的csharp语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的cpp代码
    * 参数 node - csharp代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - csharp代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行csharp代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的csharp代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.10.3 示例

##### 1.10.3.1 csharp语言代码词法解析及归类

下面是csharp语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_csharp.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
public class Solution {
    public int[] TwoSum(int[] nums, int target) {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = CSharpStyler("c#").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 24
```

##### 1.10.3.2 获得csharp语言tokenlist列表

下面是获得csharp语言tokenlist列表的用例，代码如下：

```
from editorkit import language_csharp.lexer

 main() {
 	var codeTemplate: String = """
public class Solution {
    public int[] TwoSum(int[] nums, int target) {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	CSharpProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = cppProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.11 language_python.lexer包

#### 1.11.1 介绍

language_python.lexer提供python、python3语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.11.2 主要接口

##### 1.11.2.1 PythonStyler

```
public class PythonStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行Python语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.11.2.2 PythonProcessor

```
public class PythonProcessor <: LanguageProcessor {
       /*
        * 获取Python代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<PYTHONTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<PYTHONTOKEN>>

   /*
    * 将node的python语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的python代码
    * 参数 node - python代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - python代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行python代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的python代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.11.3 示例

##### 1.11.3.1 python语言代码词法解析及归类

下面是python语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_python.lexer
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution(object):
    def twoSum(self, nums, target):
        \"\"\"
        :type nums: List[int]
        :type target: int
        :rtype: List[int]
        \"\"\"
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = PythonStyler("Python").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 42
```

##### 1.11.3.2 获得python语言tokenlist列表

下面是获得python语言tokenlist列表的用例，代码如下：

```
from editorkit import language_python.lexer

 main() {
 	var codeTemplate: String = """
public class Solution {
    public int[] TwoSum(int[] nums, int target) {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	PythonProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = pythonProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.12 language_rust.lexer包

#### 1.12.1 介绍

language_rust.lexer提供rust语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.12.2 主要接口

##### 1.12.2.1RustStyler

```
public class RustStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行Rust语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.12.2.2 RustProcessor

```
public class RustProcessor <: LanguageProcessor {
       /*
        * 获取Rust代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<RUSTTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<RUSTTOKEN>>

   /*
    * 将node的rust语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的rust代码
    * 参数 node - rust代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - rust代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行rust代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的rust代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.12.3 示例

##### 1.12.3.1 rust语言代码词法解析及归类

下面是rust语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_rust.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
impl Solution {
   pub fn two_sum(nums: Vec<i32>, target: i32) -> Vec<i32> {

   }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = RustStyler("Rust").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 26
```

##### 1.12.3.2 获得rust语言tokenlist列表

下面是获得rust语言tokenlist列表的用例，代码如下：

```
from editorkit import language_rust.lexer

 main() {
 	var codeTemplate: String = """
impl Solution {
   pub fn two_sum(nums: Vec<i32>, target: i32) -> Vec<i32> {

   }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	RustProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = rustProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```



### 1.13 language_javascript.lexer包

#### 1.13.1 介绍

language_javascript.lexer提供javascript语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.13.2 主要接口

##### 1.13.2.1 JavascriptStyler

```
public class JavascriptStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行javascript语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.13.2.2JavascriptProcessor

```
public class JavascriptProcessor <: LanguageProcessor {
       /*
        * 获取javascript代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<JAVACRIPTTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<JAVACRIPTTOKEN>>

   /*
    * 将node的javascript语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的javascript代码
    * 参数 node - javascript代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - javascript代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行javascript代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的javascript代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.13.3 示例

##### 1.13.3.1 javascript语言代码词法解析及归类

下面是javascript语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_javascript.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var twoSum = function(nums, target) {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = JavascriptStyler("JavaScript").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 35
```

##### 1.13.3.2 获得javascript语言tokenlist列表

下面是获得javascript语言tokenlist列表的用例，代码如下：

```
from editorkit import language_javascript.lexer

 main() {
 	var codeTemplate: String = """
/**
 * @param {number[]} nums
 * @param {number} target
 * @return {number[]}
 */
var twoSum = function(nums, target) {

};
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	JavascriptProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = javascriptProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.14 language_typescript.lexer包

#### 1.14.1 介绍

language_typescript.lexer提供typescript语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.14.2 主要接口

##### 1.14.2.1 TypescriptStyler

```
public class TypescriptStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行typescript语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.14.2.2 TypescriptProcessor

```
public class TypescriptProcessor <: LanguageProcessor {
       /*
        * 获取typescript代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<TYPECRIPTTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<TYPECRIPTTOKEN>>

   /*
    * 将node的typescript语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的typescript代码
    * 参数 node - typescript代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - typescript代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行typescript代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的typescript代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.14.3 示例

##### 1.14.3.1 typescript语言代码词法解析及归类

下面是typescript语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_typescript.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = TypescriptStyler("TypeScript").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

运行结果如下：

```
typeList size is 20
```

##### 1.14.3.2 获得typescript语言tokenlist列表

下面是获得typescript语言tokenlist列表的用例，代码如下：

```
from editorkit import language_typescript.lexer

 main() {
 	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	TypescriptProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = typescriptProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.15 treesitter包

#### 1.15.1 介绍

treesitter提供仓颉代码解析库相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.15.2 主要接口

##### 1.15.2.1 Languages

```
public class Languages {
   /*
    * 获得指向C语言的结构体指针
    *
    * 返回值: 指向C语言的结构体指针类型
    */
    public static func C(): CPointer<Unit> {
        unsafe { tree_sitter_c() }
    }

   /*
    * 获得指向Cangjie语言的结构体指针
    *
    * 返回值: 指向Cangjie语言的结构体指针类型
    */
    public static func Cangjie(): CPointer<Unit> {
        unsafe { tree_sitter_char() }
    }

   /*
    * 获得指向Kotlin语言的结构体指针
    *
    * 返回值: 指向Kotlin语言的结构体指针类型
    */
    public static func Kotlin(): CPointer<Unit> {
        unsafe { tree_sitter_kotlin() }
    }

   /*
    * 获得指向Java语言的结构体指针
    *
    * 返回值: 指向Java语言的结构体指针类型
    */
    public static func Java(): CPointer<Unit> {
        unsafe { tree_sitter_java() }
    }

   /*
    * 获得指向Go语言的结构体指针
    *
    * 返回值: 指向Go语言的结构体指针类型
    */
    public static func Go(): CPointer<Unit> {
        unsafe { tree_sitter_go() }
    }

   /*
    * 获得指向Cpp语言的结构体指针
    *
    * 返回值: 指向Cpp语言的结构体指针类型
    */
    public static func Cpp(): CPointer<Unit> {
        unsafe { tree_sitter_cpp() }
    }

   /*
    * 获得指向CSharp语言的结构体指针
    *
    * 返回值: 指向CSharp语言的结构体指针类型
    */
    public static func CSharp(): CPointer<Unit> {
        unsafe { tree_sitter_c_sharp() }
    }

   /*
    * 获得指向Javascript语言的结构体指针
    *
    * 返回值: 指向Javascript语言的结构体指针类型
    */
    public static func Javascript(): CPointer<Unit> {
        unsafe { tree_sitter_javascript() }
    }

   /*
    * 获得指向Typescript语言的结构体指针
    *
    * 返回值: 指向Typescript语言的结构体指针类型
    */
	public static func Typescript(): CPointer<Unit> {
        unsafe { tree_sitter_tsx() }
    }

   /*
    * 获得指向Rust语言的结构体指针
    *
    * 返回值: 指向Rust语言的结构体指针类型
    */
    public static func Rust(): CPointer<Unit> {
        unsafe { tree_sitter_rust() }
    }

	/*
    * 获得指向Python语言的结构体指针
    *
    * 返回值: 指向Python语言的结构体指针类型
    */
    public static func Python(): CPointer<Unit> {
        unsafe { tree_sitter_python() }
    }
    
 	/*	
    * 获得指向Php语言的结构体指针
    *
    * 返回值: 指向Php语言的结构体指针类型
    */
    public static func Php(): CPointer<Unit> {
        unsafe { tree_sitter_php() }
    }

 	/*	
    * 获得指向Ruby语言的结构体指针
    *
    * 返回值: 指向Ruby语言的结构体指针类型
    */
    public static func Ruby(): CPointer<Unit> {
        unsafe { tree_sitter_ruby() }
    }
    
 	/*	
    * 获得指向Sql语言的结构体指针
    *
    * 返回值: 指向Sql语言的结构体指针类型
    */
    public static func Sql(): CPointer<Unit> {
        unsafe { tree_sitter_sql() }
    }

 	/*	
    * 获得指向Lua语言的结构体指针
    *
    * 返回值: 指向Lua语言的结构体指针类型
    */
    public static func Lua(): CPointer<Unit> {
        unsafe { tree_sitter_lua() }
    }

 	/*	
    * 获得指向Dart语言的结构体指针
    *
    * 返回值: 指向Dart语言的结构体指针类型
    */
    public static func Dart(): CPointer<Unit> {
        unsafe { tree_sitter_dart() }
    }
 	/*	
    * 获得指向Elixir语言的结构体指针
    *
    * 返回值: 指向Elixir语言的结构体指针类型
    */
    public static func Elixir(): CPointer<Unit> {
        unsafe { tree_sitter_elixir() }
    }
 	/*	
    * 获得指向Erlang语言的结构体指针
    *
    * 返回值: 指向Erlang语言的结构体指针类型
    */
    public static func Erlang(): CPointer<Unit> {
        unsafe { tree_sitter_erlang() }
    }
 	/*	
    * 获得指向Scala语言的结构体指针
    *
    * 返回值: 指向Scala语言的结构体指针类型
    */
    public static func Scala(): CPointer<Unit> {
        unsafe { tree_sitter_scala() }
    }
    
    /*	
    * 获得指向Html语言的结构体指针
    *
    * 返回值: 指向Html语言的结构体指针类型
    */
    public static func Html(): CPointer<Unit> {
        unsafe { tree_sitter_html() }
    }

	/*	
    * 获得指向Bash语言的结构体指针
    *
    * 返回值: 指向Bash语言的结构体指针类型
    */
    public static func Bash(): CPointer<Unit> {
        unsafe { tree_sitter_bash() }
    }

	/*	
    * 获得指向Racket语言的结构体指针
    *
    * 返回值: 指向Racket语言的结构体指针类型
    */
    public static func Racket(): CPointer<Unit> {
        unsafe { tree_sitter_racket() }
    }

	/*	
    * 获得指向Objc语言的结构体指针
    *
    * 返回值: 指向Objc语言的结构体指针类型
    */
    public static func Objc(): CPointer<Unit> {
        unsafe { tree_sitter_objc() }
    }

	/*	
    * 获得指向Objcpp语言的结构体指针
    *
    * 返回值: 指向Objcpp语言的结构体指针类型
    */
    public static func Objcpp(): CPointer<Unit> {
        unsafe { tree_sitter_objcpp() }
    }

	/*	
    * 获得指向Haskell语言的结构体指针
    *
    * 返回值: 指向Haskell语言的结构体指针类型
    */
    public static func Haskell(): CPointer<Unit> {
        unsafe { tree_sitter_haskell() }
    }

	/*	
    * 获得指向Perl语言的结构体指针
    *
    * 返回值: 指向Perl语言的结构体指针类型
    */
    public static func Perl(): CPointer<Unit> {
        unsafe { tree_sitter_perl() }
    }

	/*	
    * 获得指向R语言的结构体指针
    *
    * 返回值: 指向R语言的结构体指针类型
    */
    public static func R(): CPointer<Unit> {
        unsafe { tree_sitter_r() }
    }
}
```

##### 1.15.2.2 Node

```
public class Node {
   /*
    * TSNode结构体构造得到Node对象
    *
    * 返回值: Node对象
    */
    public init(node: TSNode) {
        this.node = node
    }
  
   /*
    * Node对象值是否为空
    *
    * 返回值: Bool字面量
    */
    public func isNull(): Bool {
        unsafe { ts_node_is_null(this.node) }
    }

   /*
    * 通过索引获得当前Node的孩子
    *
    * 返回值: Node对象
    */
    public func getChild(child_index: UInt32): Node {
        let child = unsafe { ts_node_child(this.node, child_index) }
        Node(child)
    }
  
   /*
    * 获得当前Node孩子数量
    *
    * 返回值: UInt32
    */
    public func getChildCount(): UInt32 {
        unsafe { ts_node_child_count(this.node) }
    }

   /*
    * 获得当前Node的startByte的属性值
    *
    * 返回值: UInt32
    */
    public func getStartByte(): UInt32 {
        unsafe { ts_node_start_byte(this.node) }
    }

   /*
    * 获得当前Node的endByte的属性值
    *
    * 返回值: UInt32
    */
    public func getEndByte(): UInt32 {
        unsafe { ts_node_end_byte(this.node) }
    }

   /*
    * 获得当前Node的type的属性值
    *
    * 返回值: CString
    */
    public func getNodeType(): CString {
        unsafe { ts_node_type(this.node) }
    }

   /*
    * 判断当前Node是否包含错误
    *
    * 返回值: Bool
    */
    public func hasError(): Bool {
        unsafe { ts_node_has_error(this.node) }
    }

   /*
    * 从给定的节点开始创建一个新的树形游标
    *
    * 返回值: TreeCursor对象
    */
    public func walk(): TreeCursor {
        let cursor = unsafe { ts_tree_cursor_new(this.node) }
        TreeCursor(cursor);
    }

   /*
    * 获得Node对象的属性node
    *
    * 返回值: TSNode
    */
    public func getNode() {
        this.node
    }
}
```

##### 1.15.2.3 Parser

```
public class Parser {
   /*
    * 构造得到Parser对象
    *
    * 返回值: Parser对象
    */
    public init() {
        this.parser = unsafe { ts_parser_new() }
    }

   /*
    * 设置Parser用于解析的语言
    *
    * 参数 language - 用于代码解析的语言
    * 返回值: Bool字面量
    */
    public func setLanguage(language: CPointer<Unit>): Bool {
        unsafe { ts_parser_set_language(this.parser, language) }
    }

   /*
    * 使用Parser做代码解析
    *
    * 参数 old_tree - 原先的解析树old_tree
    * 参数 string - 解析的代码
    * 参数 length - 解析代码的长度
    * 返回值: 解析树Tree对象
    */
    public func parseString(old_tree: Tree, string: CString, length: UInt32): Tree {
        let sourceCode: CString = unsafe { LibC.mallocCString(content) }
        let sourceLen: UInt32 = UInt32(sourceCode.size())
        let tree = unsafe { ts_parser_parse_string(this.parser, CPointer<Unit>(), sourceCode, sourceLen) }
        let cjTree = Tree(tree)
        unsafe { LibC.free(sourceCode) }
        cjTree
    }

   /*
    * 将parser属性值在垃圾回收时释放
    *
    */
    public func close() {
        unsafe { ts_parser_delete(this.parser) }
    }

   /*
    * 获得Parser对象的属性parser
    *
    * 返回值: CPointer<Unit>
    */
    public func getParser() {
        parser
    }
}
```

##### 1.15.2.4 Tree

```
public class Tree {
   /*
    * tree指针构造得到Tree对象
    *
    * 返回值: Tree对象
    */
    public init(tree: CPointer<Unit>) {
        this.tree = tree
    }

   /*
    * 获得Tree的根节点
    *
    * 返回值: Node对象
    */
    public func getRootNode(): Node {
        let node = unsafe { ts_tree_root_node(this.tree) }
        Node(node)
    }

   /*
    * 将tree属性值在垃圾回收时释放
    *
    */
    public func close() {
        unsafe { ts_tree_delete(this.tree) }
    }

   /*
    * 获得Tree对象的属性tree
    *
    * 返回值: CPointer<Unit>
    */
    public func getTree() {
        tree
    }
}
```

#### 1.15.3 示例

```
import treesitter.*

public func parseCode(content: String): Unit {
	let parser = Parser()
	parser.setLanguage(Languages.C())

	let tree: Tree = parser.parseString(content)
	let rootNode: Node = tree.getRootNode()
  
	tree.close()
        parser.close()
}
```

### 1.16 language_php.lexer包

#### 1.16.1 介绍

language_php.lexer提供php语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.16.2 主要接口

##### 1.16.2.1 PhpStyler

```
public class PhpStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行php语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.16.2.2 PhpProcessor

```
public class PhpProcessor <: LanguageProcessor {
       /*
        * 获取php代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<PHPTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<PHPTOKEN>>

   /*
    * 将node的php语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的php代码
    * 参数 node - php代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - php代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行php代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的php代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.16.3 示例

##### 1.16.3.1 php语言代码词法解析及归类

下面是php语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_php.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
<?php

class Solution {

    /**
     * @param Integer[] $nums
     * @param Integer $target
     * @return Integer[]
     */
    function twoSum($nums, $target) {

    }
}
?>
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = PhpStyler("Php").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.16.3.2 获得php语言tokenlist列表

下面是获得php语言tokenlist列表的用例，代码如下：

```
from editorkit import language_php.lexer

 main() {
 	var codeTemplate: String = """
<?php

class Solution {

    /**
     * @param Integer[] $nums
     * @param Integer $target
     * @return Integer[]
     */
    function twoSum($nums, $target) {

    }
}
?>
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	PhpProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = phpProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.17 language_ruby.lexer包

#### 1.17.1 介绍

language_ruby.lexer提供ruby语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.17.2 主要接口

##### 1.17.2.1 RubyStyler

```
public class RubyStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行ruby语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.17.2.2 RubyProcessor

```
public class RubyProcessor <: LanguageProcessor {
       /*
        * 获取ruby代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<RUBYTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<RUBYTOKEN>>

   /*
    * 将node的ruby语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的ruby代码
    * 参数 node - ruby代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - ruby代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行ruby代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的ruby代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.17.3 示例

##### 1.17.3.1 ruby语言代码词法解析及归类

下面是ruby语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_ruby.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)

end
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = RubyStyler("Ruby").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.17.3.2 获得ruby语言tokenlist列表

下面是获得ruby语言tokenlist列表的用例，代码如下：

```
from editorkit import language_ruby.lexer

 main() {
 	var codeTemplate: String = """
# @param {Integer[]} nums
# @param {Integer} target
# @return {Integer[]}
def two_sum(nums, target)

end
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	RubyProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = rubyProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.18 language_sql.lexer包

#### 1.18.1 介绍

language_sql.lexer提供sql语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.18.2 主要接口

##### 1.18.2.1 SqlStyler

```
public class SqlStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行sql语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.18.2.2 SqlProcessor

```
public class SqlProcessor <: LanguageProcessor {
       /*
        * 获取Sql代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<SQLTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<SQLTOKEN>>

   /*
    * 将node的Sql语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的Sql代码
    * 参数 node - Sql代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - Sql代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行Sql代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的Sql代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.18.3 示例

##### 1.18.3.1 sql语言代码词法解析及归类

下面是sql语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_sql.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
-- 如果test数据库不存在，就创建test数据库：
CREATE DATABASE IF NOT EXISTS test;

-- 切换到test数据库
USE test;

-- 删除classes表和students表（如果存在）：
DROP TABLE IF EXISTS classes;
DROP TABLE IF EXISTS students;

-- 创建classes表：
CREATE TABLE classes (
id BIGINT NOT NULL AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 创建students表：
CREATE TABLE students (
id BIGINT NOT NULL AUTO_INCREMENT,
class_id BIGINT NOT NULL,
name VARCHAR(100) NOT NULL,
gender VARCHAR(1) NOT NULL,
score INT NOT NULL,
PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 插入classes记录：
INSERT INTO classes(id, name) VALUES (1, '一班');
INSERT INTO classes(id, name) VALUES (2, '二班');
INSERT INTO classes(id, name) VALUES (3, '三班');
INSERT INTO classes(id, name) VALUES (4, '四班');

-- 插入students记录：
INSERT INTO students (id, class_id, name, gender, score) VALUES (1, 1, '小明', 'M', 90);
INSERT INTO students (id, class_id, name, gender, score) VALUES (2, 1, '小红', 'F', 95);
INSERT INTO students (id, class_id, name, gender, score) VALUES (3, 1, '小军', 'M', 88);
INSERT INTO students (id, class_id, name, gender, score) VALUES (4, 1, '小米', 'F', 73);
INSERT INTO students (id, class_id, name, gender, score) VALUES (5, 2, '小白', 'F', 81);
INSERT INTO students (id, class_id, name, gender, score) VALUES (6, 2, '小兵', 'M', 55);
INSERT INTO students (id, class_id, name, gender, score) VALUES (7, 2, '小林', 'M', 85);
INSERT INTO students (id, class_id, name, gender, score) VALUES (8, 3, '小新', 'F', 91);
INSERT INTO students (id, class_id, name, gender, score) VALUES (9, 3, '小王', 'M', 89);
INSERT INTO students (id, class_id, name, gender, score) VALUES (10, 3, '小丽', 'F', 85);

-- OK:
SELECT 'ok' as 'result:';
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = SqlStyler("Sql").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.18.3.2 获得sql语言tokenlist列表

下面是获得sql语言tokenlist列表的用例，代码如下：

```
from editorkit import language_Sql.lexer

 main() {
 	var codeTemplate: String = """
-- 如果test数据库不存在，就创建test数据库：
CREATE DATABASE IF NOT EXISTS test;

-- 切换到test数据库
USE test;

-- 删除classes表和students表（如果存在）：
DROP TABLE IF EXISTS classes;
DROP TABLE IF EXISTS students;

-- 创建classes表：
CREATE TABLE classes (
id BIGINT NOT NULL AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 创建students表：
CREATE TABLE students (
id BIGINT NOT NULL AUTO_INCREMENT,
class_id BIGINT NOT NULL,
name VARCHAR(100) NOT NULL,
gender VARCHAR(1) NOT NULL,
score INT NOT NULL,
PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 插入classes记录：
INSERT INTO classes(id, name) VALUES (1, '一班');
INSERT INTO classes(id, name) VALUES (2, '二班');
INSERT INTO classes(id, name) VALUES (3, '三班');
INSERT INTO classes(id, name) VALUES (4, '四班');

-- 插入students记录：
INSERT INTO students (id, class_id, name, gender, score) VALUES (1, 1, '小明', 'M', 90);
INSERT INTO students (id, class_id, name, gender, score) VALUES (2, 1, '小红', 'F', 95);
INSERT INTO students (id, class_id, name, gender, score) VALUES (3, 1, '小军', 'M', 88);
INSERT INTO students (id, class_id, name, gender, score) VALUES (4, 1, '小米', 'F', 73);
INSERT INTO students (id, class_id, name, gender, score) VALUES (5, 2, '小白', 'F', 81);
INSERT INTO students (id, class_id, name, gender, score) VALUES (6, 2, '小兵', 'M', 55);
INSERT INTO students (id, class_id, name, gender, score) VALUES (7, 2, '小林', 'M', 85);
INSERT INTO students (id, class_id, name, gender, score) VALUES (8, 3, '小新', 'F', 91);
INSERT INTO students (id, class_id, name, gender, score) VALUES (9, 3, '小王', 'M', 89);
INSERT INTO students (id, class_id, name, gender, score) VALUES (10, 3, '小丽', 'F', 85);

-- OK:
SELECT 'ok' as 'result:';
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	PhpProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = SqlProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.19 language_dart.lexer包

#### 1.19.1 介绍

language_dart.lexer提供dart语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.19.2 主要接口

##### 1.19.2.1 DartStyler

```
public class DartStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行dart语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.19.2.2 DartProcessor

```
public class DartProcessor <: LanguageProcessor {
       /*
        * 获取dart代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<DARTTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<DARTTOKEN>>

   /*
    * 将node的dart语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的dart代码
    * 参数 node - dart代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - dart代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行dart代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的dart代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.19.3 示例

##### 1.19.3.1 dart语言代码词法解析及归类

下面是dart语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_dart.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
class Solution {
  List<int> twoSum(List<int> nums, int target) {

  }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = DartStyler("Dart").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.19.3.2 获得dart语言tokenlist列表

下面是获得dart语言tokenlist列表的用例，代码如下：

```
from editorkit import language_dart.lexer

 main() {
 	var codeTemplate: String = """
class Solution {
  List<int> twoSum(List<int> nums, int target) {

  }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	DartProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = dartProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.20 language_scala.lexer包

#### 1.20.1 介绍

language_scala.lexer提供scala语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.20.2 主要接口

##### 1.20.2.1 ScalaStyler

```
public class ScalaStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行scala语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.20.2.2 ScalaProcessor

```
public class ScalaProcessor <: LanguageProcessor {
       /*
        * 获取scala代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<SCALATOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<SCALATOKEN>>

   /*
    * 将node的scala语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的scala代码
    * 参数 node - scala代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - scala代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行scala代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的scala代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.20.3 示例

##### 1.20.3.1 scala语言代码词法解析及归类

下面是scala语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_scala.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
object Solution {
    def twoSum(nums: Array[Int], target: Int): Array[Int] = {

    }
}
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = ScalaStyler("Scala").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.20.3.2 获得scala语言tokenlist列表

下面是获得scala语言tokenlist列表的用例，代码如下：

```
from editorkit import language_scala.lexer

 main() {
 	var codeTemplate: String = """
object Solution {
    def twoSum(nums: Array[Int], target: Int): Array[Int] = {

    }
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	ScalaProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = scalaProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.21 language_erlang.lexer包

#### 1.21.1 介绍

language_erlang.lexer提供erlang语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.21.2 主要接口

##### 1.21.2.1 ErlangStyler

```
public class ErlangStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行erlang语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.21.2.2 ErlangProcessor

```
public class ErlangProcessor <: LanguageProcessor {
       /*
        * 获取erlang代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<ERLANGTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<ERLANGTOKEN>>

   /*
    * 将node的erlang语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的erlang代码
    * 参数 node - erlang代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - erlang代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行erlang代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的erlang代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.21.3 示例

##### 1.21.3.1 erlang语言代码词法解析及归类

下面是erlang语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_erlang.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
-spec two_sum(Nums :: [integer()], Target :: integer()) -> [integer()].
two_sum(Nums, Target) ->
  .
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = ErlangStyler("Erlang").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.21.3.2 获得erlang语言tokenlist列表

下面是获得erlang语言tokenlist列表的用例，代码如下：

```
from editorkit import language_erlang.lexer

 main() {
 	var codeTemplate: String = """
-spec two_sum(Nums :: [integer()], Target :: integer()) -> [integer()].
two_sum(Nums, Target) ->
  .
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	ErlangProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = erlangProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.22 language_elixir.lexer包

#### 1.22.1 介绍

language_elixir.lexer提供elixir语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.22.2 主要接口

##### 1.22.2.1 ElixirStyler

```
public class ElixirStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行elixir语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.22.2.2 ElixirProcessor

```
public class ElixirProcessor <: LanguageProcessor {
       /*
        * 获取elixir代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<ELIXIRTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<ELIXIRTOKEN>>

   /*
    * 将node的elixir语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的elixir代码
    * 参数 node - elixir代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - elixir代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行elixir代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的elixir代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.22.3 示例

##### 1.22.3.1 elixir语言代码词法解析及归类

下面是elixir语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_elixir.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
defmodule Solution do
  @spec two_sum(nums :: [integer], target :: integer) :: [integer]
  def two_sum(nums, target) do

  end
end
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = ElixirStyler("Elixir").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.22.3.2 获得elixir语言tokenlist列表

下面是获得elixir语言tokenlist列表的用例，代码如下：

```
from editorkit import language_elixir.lexer

 main() {
 	var codeTemplate: String = """
defmodule Solution do
  @spec two_sum(nums :: [integer], target :: integer) :: [integer]
  def two_sum(nums, target) do

  end
end
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	ElixirProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = elixirProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.23 language_lua.lexer包

#### 1.23.1 介绍

language_lua.lexer提供lua语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.23.2 主要接口

##### 1.23.2.1 LuaStyler

```
public class LuaStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行lua语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.23.2.2 LuaProcessor

```
public class LuaProcessor <: LanguageProcessor {
       /*
        * 获取lua代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<LUATOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<LUATOKEN>>

   /*
    * 将node的lua语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的lua代码
    * 参数 node - lua代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - lua代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行lua代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的lua代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.23.3 示例

##### 1.23.3.1 lua语言代码词法解析及归类

下面是lua语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_lua.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
functionTable = {}
testString = "atad atad atad"

function a(param)
    print("hello " .. param)
end

functionTable[1] = "a"

load(functionTable[1].."(testString)")()
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = LuaStyler("Lua").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.23.3.2 获得lua语言tokenlist列表

下面是获得lua语言tokenlist列表的用例，代码如下：

```
from editorkit import language_lua.lexer

 main() {
 	var codeTemplate: String = """
functionTable = {}
testString = "atad atad atad"

function a(param)
    print("hello " .. param)
end

functionTable[1] = "a"

load(functionTable[1].."(testString)")()
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	LuaProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = luaProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.24 language_html.lexer包

#### 1.24.1 介绍

language_html.lexer提供html语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.24.2 主要接口

##### 1.24.2.1 HtmlStyler

```
public class HtmlStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行html语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.24.2.2 HtmlProcessor

```
public class HtmlProcessor <: LanguageProcessor {
       /*
        * 获取html代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<HTMLTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<HTMLTOKEN>>

   /*
    * 将node的html语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的html代码
    * 参数 node - html代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - html代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行html代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的html代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.24.3 示例

##### 1.24.3.1 html语言代码词法解析及归类

下面是html语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_html.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = HtmlStyler("Html").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.24.3.2 获得html语言tokenlist列表

下面是获得html语言tokenlist列表的用例，代码如下：

```
from editorkit import language_html.lexer

 main() {
 	var codeTemplate: String = """
<!DOCTYPE html>
<html>
<head>
<style>
img {
  width: 100%;
}
</style>
</head>
<body>

<img src="html5.gif" alt="HTML5 图标" width="128" height="128">

<img src="html5.gif" alt="HTML5 图标" style="width:128px;height:128px;">

</body>
</html>
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	HtmlProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = htmlProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.25 language_bash.lexer包

#### 1.25.1 介绍

language_bash.lexer提供bash语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.25.2 主要接口

##### 1.25.2.1 BashStyler

```
public class BashStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行bash语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.25.2.2 BashProcessor

```
public class BashProcessor <: LanguageProcessor {
       /*
        * 获取bash代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<BASHTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<BASHTOKEN>>

   /*
    * 将node的bash语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的bash代码
    * 参数 node - bash代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - bash代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行bash代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的bash代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.25.3 示例

##### 1.25.3.1 bash语言代码词法解析及归类

下面是bash语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_bash.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = BashStyler("Bash").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.25.3.2 获得bash语言tokenlist列表

下面是获得bash语言tokenlist列表的用例，代码如下：

```
from editorkit import language_bash.lexer

 main() {
 	var codeTemplate: String = """
#!/bin/bash

echo "Enter username"
read username
echo "Enter password"
read password

if [[ ( $username == "admin" && $password == "secret" ) ]]; then
echo "valid user"
else
echo "invalid user"
fi
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	BashProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = bashProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.26 language_racket.lexer包

#### 1.26.1 介绍

language_racket.lexer提供racket语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.26.2 主要接口

##### 1.26.2.1 RacketStyler

```
public class RacketStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行racket语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.26.2.2 RacketProcessor

```
public class RacketProcessor <: LanguageProcessor {
       /*
        * 获取racket代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<RACKETTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<RACKETTOKEN>>

   /*
    * 将node的racket语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的racket代码
    * 参数 node - racket代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - racket代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行racket代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的racket代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.26.3 示例

##### 1.26.3.1 racket语言代码词法解析及归类

下面是racket语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_racket.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = RacketStyler("Racket").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.26.3.2 获得racket语言tokenlist列表

下面是获得racket语言tokenlist列表的用例，代码如下：

```
from editorkit import language_racket.lexer

 main() {
 	var codeTemplate: String = """
#!/bin/racket

echo "Enter username"
read username
echo "Enter password"
read password

if [[ ( $username == "admin" && $password == "secret" ) ]]; then
echo "valid user"
else
echo "invalid user"
fi
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	RacketProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = racketProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.27 language_objc.lexer包

#### 1.27.1 介绍

language_objc.lexer提供objc语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.27.2 主要接口

##### 1.27.2.1 ObjCStyler

```
public class ObjCStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行objc语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.27.2.2 ObjCProcessor

```
public class ObjCProcessor <: LanguageProcessor {
       /*
        * 获取objc代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<OBJCTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<OBJCTOKEN>>

   /*
    * 将node的objc语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的objc代码
    * 参数 node - objc代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - objc代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行objc代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的objc代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.27.3 示例

##### 1.27.3.1 objc语言代码词法解析及归类

下面是objc语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_objc.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = ObjCStyler("ObjC").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.27.3.2 获得objc语言tokenlist列表

下面是获得objc语言tokenlist列表的用例，代码如下：

```
from editorkit import language_objc.lexer

 main() {
 	var codeTemplate: String = """
#import <Foundation/Foundation.h>

int main(int argc, char *argv[]) {

    @autoreleasepool {
        NSLog(@"Hello World!");
    }

   return 0;
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	ObjCProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = objcProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.28 language_objcpp.lexer包

#### 1.28.1 介绍

language_objcpp.lexer提供objcpp语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.28.2 主要接口

##### 1.28.2.1 ObjCppStyler

```
public class ObjCppStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行objcpp语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.28.2.2 ObjCppProcessor

```
public class ObjCppProcessor <: LanguageProcessor {
       /*
        * 获取objcpp代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<OBJCPPTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<OBJCPPTOKEN>>

   /*
    * 将node的objcpp语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的objcpp代码
    * 参数 node - objcpp代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - objcpp代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行objcpp代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的objcpp代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.28.3 示例

##### 1.28.3.1 objcpp语言代码词法解析及归类

下面是objcpp语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_objcpp.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = ObjCppStyler("ObjCpp").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.28.3.2 获得objcpp语言tokenlist列表

下面是获得objcpp语言tokenlist列表的用例，代码如下：

```
from editorkit import language_objcpp.lexer

 main() {
 	var codeTemplate: String = """
#import <Foundation/Foundation.h>

int main(int argc, char *argv[]) {

    @autoreleasepool {
        NSLog(@"Hello World!");
    }

   return 0;
}
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	ObjCppProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = objcppProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.29 language_haskell.lexer包

#### 1.29.1 介绍

language_haskell.lexer提供haskell语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.29.2 主要接口

##### 1.29.2.1 HaskellStyler

```
public class HaskellStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行haskell语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.29.2.2 HaskellProcessor

```
public class HaskellProcessor <: LanguageProcessor {
       /*
        * 获取haskell代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<HASKELLTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<HASKELLTOKEN>>

   /*
    * 将node的haskell语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的haskell代码
    * 参数 node - haskell代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - haskell代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行haskell代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的haskell代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.29.3 示例

##### 1.29.3.1 haskell语言代码词法解析及归类

下面是haskell语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_haskell.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = HaskellStyler("Haskell").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.29.3.2 获得haskell语言tokenlist列表

下面是获得haskell语言tokenlist列表的用例，代码如下：

```
from editorkit import language_haskell.lexer

 main() {
 	var codeTemplate: String = """
roots :: (Float, Float, Float) -> (Float, Float)
roots (a,b,c) = (x1, x2) where
   x1 = e + sqrt d / (2 * a)
   x2 = e - sqrt d / (2 * a)
   d = b * b - 4 * a * c
   e = - b / (2 * a)
main = do
   putStrLn "The roots of our Polynomial equation are:"
   print (roots(1,-8,6))
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	HaskellProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = haskellProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.30 language_perl.lexer包

#### 1.30.1 介绍

language_perl.lexer提供perl语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.30.2 主要接口

##### 1.30.2.1 PerlStyler

```
public class PerlStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行perl语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.30.2.2 PerlProcessor

```
public class PerlProcessor <: LanguageProcessor {
       /*
        * 获取perl代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<PERLTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<PERLTOKEN>>

   /*
    * 将node的perl语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的perl代码
    * 参数 node - perl代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - perl代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行perl代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的perl代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.30.3 示例

##### 1.30.3.1 perl语言代码词法解析及归类

下面是perl语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_perl.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = PerlStyler("Perl").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.30.3.2 获得perl语言tokenlist列表

下面是获得perl语言tokenlist列表的用例，代码如下：

```
from editorkit import language_perl.lexer

 main() {
 	var codeTemplate: String = """
#!/usr/bin/perl
$age = 25;             # An integer assignment
$name = "John Paul";   # A string
$salary = 1445.50;     # A floating point
print "Age = $age\n";
print "Name = $name\n";
print "Salary = $salary\n";
12345678
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	PerlProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = perlProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```

### 1.31 language_r.lexer包

#### 1.31.1 介绍

language_r.lexer提供r语言代码词法解析及归类相关功能的接口，此包中的接口受当前版本仓颉语法限制，跨包调用接口需用public修饰，实际为内部接口，不对外使用。

#### 1.31.2 主要接口

##### 1.31.2.1 RStyler

```
public class RStyler <: LanguageStyler {
	/*
     * 构造方法
     * 
     * 参数 String - 编程语言名称
     */
    public init(languageName: String)

	/*
     * 进行r语言代码词法分析及归类
     * 
     * 参数 String - 代码上下文
     * 参数 oldTree - 代码语法树
     * 返回值 ArrayList<SyntaxHighlightResult> - 需要高亮的token位置信息及着色类型
     */
    public func execute(spansValue: String, oldTree: Tree): ArrayList<SyntaxHighlightResult> 
}
```

##### 1.31.2.2 RProcessor

```
public class RProcessor <: LanguageProcessor {
       /*
        * 获取r代码解析后的token列表
        *
        * 返回值: ArrayList<TokenInfo<RTOKEN>>
        */
	public func getTokenList(): ArrayList<TokenInfo<RTOKEN>>

   /*
    * 将node的r语言解析结果TokenInfo插入tokenList列表
    *
    * 参数 source - 待解析的r代码
    * 参数 node - r代码解析树tree-sitter中的当前解析节点node
    * 参数 parent - r代码解析树tree-sitter中的当前解析节点的父节点
    */
	public func pushTokenList(source: CString, node: Node, parent: Option<Node>): Unit

   /*
    * 对spansValue字符串进行r代码解析，并将解析结果放置于tokenList列表
    *
    * 参数 spansValue - 待解析的r代码
    * 参数 oldTree - 代码语法树
    */
	public func execute(spansValue: String, oldTree: Tree): Unit
}
```

#### 1.31.3 示例

##### 1.31.3.1 r语言代码词法解析及归类

下面是r语言代码词法解析及归类的用例，代码如下

```
from editorkit import language_r.lexer.*
from editorkit import treesitter.*

main() {
	var codeTemplate: String = """
function twoSum(nums: number[], target: number): number[] {

};
"""
	var lineStart = 0
	var lineEnd = codeTemplate.size
	var typeList: ArrayList<SyntaxHighlightResult> = RStyler("R").execute(codeTemplate, lineStart, lineEnd)
	println("typeList size is ${typeList.size}")
}
```

##### 1.31.3.2 获得r语言tokenlist列表

下面是获得r语言tokenlist列表的用例，代码如下：

```
from editorkit import language_r.lexer

 main() {
 	var codeTemplate: String = """
table = data.frame(
    姓名 = c("张三", "李四"),
    工号 = c("001","002"),
    月薪 = c(1000, 2000)
)
# 获取数据结构
str(table)
 """
    var lineStart = 0
	var lineEnd = codeTemplate.size
 	RProcessor().execute(codeTemplate, lineStart, lineEnd)
    var lexer = rProcessor.getTokenList()
    for (tokenInfo in lexer) {
        println("start byte: ${tokenInfo.getStart()}, end byte: ${tokenInfo.getEnd()")
    }
 }
```


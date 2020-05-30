### 1. Formatting the code DBSS specific from a parse tree

Based on the following example code:

```
CREATE PACKAGE my_package
IS
    FUNCTION my_function 
        RETURN BOOLEAN;
END my_package;
```

and the resulting parse tree:

```erlang
...> ParseTree.
[#{plsqlUnit =>
       #{createPackage@ =>
             #{createPackage =>
                   #{plsqlPackageSource@ =>
                         #{plsqlPackageSource =>
                               #{asIs@ => "IS",
                                 packageItemList@ =>
                                     [#{packageFunctionDeclaration =>
                                            #{functionHeading@ =>
                                                  #{functionHeading =>
                                                        #{name@ =>
                                                              "my_function",
                                                          return@ =>
                                                              #{dataType =>
                                                                    #{class@ =>
                                                                          plsql,
                                                                      type@ =>
                                                                          "BOOLEAN"}}}}}}],
                                 packageNameEnd@ => "my_package",
                                 packageNameStart@ => "my_package"}}}}}}]
```

the formatted code can be compiled DBSS specific as follows: 

```erlang
...> io:format(plsql_parser_fold:top_down(plsql_parser_format_dbss, ParseTree, [])).
<?xml version="1.0" encoding="UTF-8"?>
<Package xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="../../priv/dbss.xsd">
    <Name>my_package</Name>
    <Function>
        <Name>my_function</Name>
        <Return>
            <DataType>BOOLEAN</DataType>
        </Return>
    </Function>
</Package>
```

### 2. Formatting options

The following options can be used to control the result of the formatting process:

|variable name|possible values|default value|description|
|:---|:---:|:---:|:---|
| INDENT_SPACE              | integer value between 1 and 8          | 4              | number of spaces used per indent step | 
| INDENT_WITH               | spaces, tab                            | spaces         | **spaces**: indent with spaces | 
|                           |                                        |                | **tab**: indent with tabulator characters | 

The `plsql_parser_format_dbss` accepts either a list or a map with formatting options that differ from the default values.

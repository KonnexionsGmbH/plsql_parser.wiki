### 1. Manual created Eunit tests ###

* [SPECIAL](https://github.com/KonnexionsGmbH/plsql_parser/blob/master/test/eunit.special.tst)

All the test cases are also documentation of the current support.

### 2. Running Test Cases ###

* `SET SOURCEFILES=<test>` and run with `rebar3 eunit skip_deps=true` one specific `<test>.tst` file from the `test/eunit.` folder.

### 3. Ad-hoc testing with `plsql_parser_adhoc_test` ###

The `plsql_parser_adhoc_test` module can be used for spontaneous tests during the development process. The PL/SQL statements to be tested must be stored in the `plsql_parser_adhoc_test.tst` file, for example

```SQL
"
CREATE PACKAGE my_package
IS
    FUNCTION my_function 
        RETURN BOOLEAN;
END my_package;
".
```

The `LOPTS` and `TEST_VERSION` macros can be used to modify the tests as follows:

I. `LOPTS`

The formatting options that deviate from the standard can be defined here, for example:

```Erlang
-define(LOPTS, [
    {indent_with, space},
    {indent_space, 4}
]).
```

II. `TEST_VERSION`

- `dbss` uses the fold extension `plsql_parser_format_dbss`
- `flat` (default value) - uses the fold extension `plsql_parser_format_flat`
- `full` - uses the method `plsql_parser_test_utils:eunit_test`
 
`TEST_VERSION` `full` includes the following steps:

1. Create the parse tree and the token list of the given PL/SQL statements.
2. Create the flat version of the PL/SQL statement based the parse tree from step 1 (applying custom fold extension `plsql_parser_format_flat`).
3. Create the parse tree and the token list from the PL/SQL statement from step 2.
4. Check that the parse trees from step 1 and step 3 are identical. 
5. Create the DBSS specific version of the PL/SQL statement based the parse tree from step 1 (applying custom fold extension `plsql_parser_format_dbss`).

### 4. Formatting testing with `plsql_parser_dbss_test` ###

The file `plsql_parser_dbss_test.hrl` contains the test cases for the custom fold extension `plsql_parser_format_dbss`.


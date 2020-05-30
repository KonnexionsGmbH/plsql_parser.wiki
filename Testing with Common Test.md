### 1. Common Test Environment

All files related to **common test** (and **coverage analysis** and **eunit**) can be found in the directory `test`. 
The main components in directory `test` are:

- the **common test** suites for:
    - performance testing, e.g. `generated/ct/performance_x...x_SUITE.erl`,
    - reliability testing, e.g. `generated/ct/reliability_x...x_SUITE.erl`.
- the **eunit** test files:
    - manually created eunit test cases for plsql_parser_fold, e.g. `eunit_special.tst`.
    - generated reliability testing, e.g. `generated/eunit/reliability_x...x.tst`,
    - the spontaneous tests for development purposes: `plsql_parser_adhoc_test.tst`.
- the **source code** of:
    - the formatter testing tool for development purposes: `plsql_parser_adhoc_test`,
    - the test driver for plsql_parser_format_dbss: `plsql_parser_dbss_test`,
    - the test data generator: `plsql_parser_generator`,
    - the test driver for plsql_parser_fold: `plsql_parser_test`.
- the **Unix** and **Windows** scripts to:
    - generate test data. `gen_tests`,
    - generate test data and to run the tests: `gen_tests_and_run`,
    - perform stress testing: `stress_test`.

### 2. Running Tests

**Common test**, **eunit** and **coverage analysis** can all be executed from the command line with the appropriate rebar3 commands. 

### 3. Checking Test Results

The results of the **common test** execution can be checked in the following file:

file:///.../plsql_parser/_build/test/logs/index.html

The results of the **coverage analysis** can be checked in the following file:

file:///.../plsql_parser/_build/test/cover/index.html

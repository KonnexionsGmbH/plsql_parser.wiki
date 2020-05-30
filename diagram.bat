@ECHO OFF

REM Parameters: plsql_parser.wiki_home sed_home pandoc_home

SET plsql_parser.wiki_home=%1
SET sed_home=%2
SET pandoc_home=%3

IF "%1" == "" (
   SET plsql_parser.wiki_home=%HOME_PLSQL_PARSER.WIKI%
)

IF "%2" == "" (
   SET sed_home=%HOME_SED%
)

IF "%3" == "" (
   SET pandoc_home=%HOME_PANDOC%
)

REM HTML ---> MD converting options
ECHO ------------------------------------------
ECHO Starting converting HTML to MD
ECHO ------------------------------------------
ECHO Pandoc home            : %pandoc_home%
ECHO sed home               : %sed_home%
ECHO plsql_parser.wiki home : %plsql_parser.wiki_home%
ECHO ------------------------------------------

REM Converting the HTML document to MD format
%pandoc_home%\pandoc.exe "%HOME_PLSQL_PARSER.WIKI%\Syntax Diagram.html" -o "%HOME_PLSQL_PARSER.WIKI%\Syntax Diagram.md" -f html -t gfm

REM Replacing HTML specific features by Markup features
%sed_home%\sed.exe --in-place -f "%HOME_PLSQL_PARSER.WIKI%\diagram.sed" "%HOME_PLSQL_PARSER.WIKI%\Syntax Diagram.md"
del sed*

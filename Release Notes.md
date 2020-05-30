## Version 1.3.3

Release Date: 01.06.2020

- Adding the Konnexions Public License (KX-PL).
- Replacing Travis CI by GitHub actions.

## Version 1.3.1

Release Date: 04.06.2019

- Minor correction because of dialyzer.

## Version 1.3.0

Release Date: 27.04.2019

### Grammar changes

- **itemDeclaration**

```
New: itemDeclaration -> constantDeclaration  : '$1'.
     itemDeclaration -> exceptionDeclaration : '$1'.
     itemDeclaration -> pragmaDeclaration    : '$1'.
     itemDeclaration -> variableDeclaration  : '$1'.
      
Old: itemDeclaration -> constantDeclaration  : '$1'.
     itemDeclaration -> exceptionDeclaration : '$1'.
     itemDeclaration -> variableDeclaration  : '$1'.
```

- **pragmaDeclaration**

```
New: pragmaDeclaration -> PRAGMA EXCEPTION_INIT pragmaParameterExceptionInit           ';' : #{type => "Pragma", ...
     pragmaDeclaration -> PRAGMA RESTRICT_REFERENCES pragmaParameterRestrictReferences ';' : #{type => "Pragma", ...
     pragmaDeclaration -> PRAGMA SERIALLY_REUSABLE                                     ';' : #{type => "Pragma", ...
     pragmaDeclaration -> PRAGMA UDF                                                   ';' : #{type => "Pragma",
      
Old: n/a
```

- **pragmaParameterExceptionInit**

```
New: pragmaParameterExceptionInit -> '(' NAME ','     INTNUM ')' : #{pragmaParameter => #{name@ => unwrap_2_list('$2'), ...
     pragmaParameterExceptionInit -> '(' NAME ',' '-' INTNUM ')' : #{pragmaParameter => #{name@ => unwrap_2_list('$2'), ...
      
Old: n/a
```

- **pragmaParameterRestrictReferences**

```
New: pragmaParameterRestrictReferences -> '(' DEFAULT ',' restrictReferencesList ')' : #{pragmaParameter => #{name@ => "DEFAULT", ...
     pragmaParameterRestrictReferences -> '(' NAME    ',' restrictReferencesList ')' : #{pragmaParameter => #{name@ => unwrap_2_list('$2'), ...
      
Old: n/a
```

- **pragmaParameterRestrictReferences**

```
New: pragmaParameterRestrictReferences -> '(' DEFAULT ',' restrictReferencesList ')' : #{pragmaParameter => #{name@ => "DEFAULT",
     pragmaParameterRestrictReferences -> '(' NAME    ',' restrictReferencesList ')' : #{pragmaParameter => #{name@ => unwrap_2_list('$2'),
      
Old: n/a
```

- **restrictReferencesList**

```
New: restrictReferencesList -> RNDS                             : [#{restrictReferences => unwrap_2_list('$1') ++ " "}].
     restrictReferencesList -> RNDS      restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ " "} | '$2'].
     restrictReferencesList -> RNDS  ','                        : [#{restrictReferences => unwrap_2_list('$1') ++ ","}].
     restrictReferencesList -> RNDS  ',' restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ ","} | '$3'].
     restrictReferencesList -> RNPS                             : [#{restrictReferences => unwrap_2_list('$1') ++ " "}].
     restrictReferencesList -> RNPS      restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ " "} | '$2'].
     restrictReferencesList -> RNPS  ','                        : [#{restrictReferences => unwrap_2_list('$1') ++ ","}].
     restrictReferencesList -> RNPS  ',' restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ ","} | '$3'].
     restrictReferencesList -> TRUST                            : [#{restrictReferences => unwrap_2_list('$1') ++ " "}].
     restrictReferencesList -> TRUST     restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ " "} | '$2'].
     restrictReferencesList -> TRUST ','                        : [#{restrictReferences => unwrap_2_list('$1') ++ ","}].
     restrictReferencesList -> TRUST ',' restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ ","} | '$3'].
     restrictReferencesList -> WNDS                             : [#{restrictReferences => unwrap_2_list('$1') ++ " "}].
     restrictReferencesList -> WNDS      restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ " "} | '$2'].
     restrictReferencesList -> WNDS  ','                        : [#{restrictReferences => unwrap_2_list('$1') ++ ","}].
     restrictReferencesList -> WNDS  ',' restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ ","} | '$3'].
     restrictReferencesList -> WNPS                             : [#{restrictReferences => unwrap_2_list('$1') ++ " "}].
     restrictReferencesList -> WNPS      restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ " "} | '$2'].
     restrictReferencesList -> WNPS  ','                        : [#{restrictReferences => unwrap_2_list('$1') ++ ","}].
     restrictReferencesList -> WNPS  ',' restrictReferencesList : [#{restrictReferences => unwrap_2_list('$1') ++ ","} | '$3'].
      
Old: n/a
```

----------

## Version 1.2.1

Release Date: 25.02.2019

### Grammar changes

- **dataType_1**

```
New: dataType_1 -> BFILE                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> BINARY_DOUBLE                                                    : #{dataType => #{class@ => sql, ...
     dataType_1 -> BINARY_FLOAT                                                     : #{dataType => #{class@ => sql, ...
     dataType_1 -> BLOB                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> BOOLEAN                                                          : #{dataType => #{class@ => plsql, ...
     dataType_1 -> CHAR                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM     BYTE   ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM     CHAR   ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CLOB                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> DATE                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> FLOAT                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> FLOAT         '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY                            TO SECOND                : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY  '(' INTNUM            ')' TO SECOND                : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY                            TO SECOND '(' INTNUM ')' : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY  '(' INTNUM            ')' TO SECOND '(' INTNUM ')' : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL YEAR                           TO MONTH                 : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL YEAR '(' INTNUM            ')' TO MONTH                 : #{dataType => #{class@ => sql, ...
     dataType_1 -> LONG RAW                                                         : #{dataType => #{class@ => sql, ...
     dataType_1 -> NAME                                                             : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NAME '.' NAME                                                    : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NAME '.' NAME '.' NAME                                           : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NCHAR         '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NCLOB                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER                                                           : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER        '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER        '(' INTNUM ',' INTNUM ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NVARCHAR2     '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> RAW                                                              : #{dataType => #{class@ => sql, ...
     dataType_1 -> RAW           '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> REF CURSOR                                                       : #{dataType => #{class@ => plsql, ...
     dataType_1 -> ROWID                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                                                        : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                               WITH       TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                               WITH LOCAL TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')' WITH       TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')' WITH LOCAL TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> UROWID                                                           : #{dataType => #{class@ => sql, ...
     dataType_1 -> UROWID        '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2                                                         : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2      '(' INTNUM BYTE       ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2      '(' INTNUM CHAR       ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> XMLTYPE                                                          : #{dataType => #{class@ => sql, ...
 
Old: dataType_1 -> BFILE                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> BINARY_DOUBLE                                                    : #{dataType => #{class@ => sql, ...
     dataType_1 -> BINARY_FLOAT                                                     : #{dataType => #{class@ => sql, ...
     dataType_1 -> BLOB                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> BOOLEAN                                                          : #{dataType => #{class@ => plsql, ...
     dataType_1 -> CHAR                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM     BYTE   ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM     CHAR   ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CLOB                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> DATE                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> FLOAT                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> FLOAT         '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY                            TO SECOND                : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY  '(' INTNUM            ')' TO SECOND                : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY                            TO SECOND '(' INTNUM ')' : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY  '(' INTNUM            ')' TO SECOND '(' INTNUM ')' : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL YEAR                           TO MONTH                 : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL YEAR '(' INTNUM            ')' TO MONTH                 : #{dataType => #{class@ => sql, ...
     dataType_1 -> LONG RAW                                                         : #{dataType => #{class@ => sql, ...
     dataType_1 -> NAME                                                             : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NAME '.' NAME                                                    : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NAME '.' NAME '.' NAME                                           : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NCHAR         '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NCLOB                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER                                                           : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER        '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER        '(' INTNUM ',' INTNUM ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NVARCHAR2     '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> RAW           '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> REF CURSOR                                                       : #{dataType => #{class@ => plsql, ...
     dataType_1 -> ROWID                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                                                        : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                               WITH       TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                               WITH LOCAL TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')' WITH       TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')' WITH LOCAL TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> UROWID                                                           : #{dataType => #{class@ => sql, ...
     dataType_1 -> UROWID        '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2                                                         : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2      '(' INTNUM BYTE       ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2      '(' INTNUM CHAR       ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> XMLTYPE                                                          : #{dataType => #{class@ => sql, ...
```

- **nameExtended**

```
New: nameExtended -> API_GROUP : "api_group".
     nameExtended -> FALSE     : "false".
     nameExtended -> NAME      : unwrap_2_list('$1').
     nameExtended -> NONE      : "none".
     nameExtended -> TRUE      : "true".
 
Old: nameExtended -> API_GROUP : "api_group".
     nameExtended -> FALSE     : "false".
     nameExtended -> NAME      : unwrap_2_list('$1').
     nameExtended -> TRUE      : "true".
```

- **objectPrivilegeType**

```
New: objectPrivilegeType -> INDEX               : unwrap_2_list('$1').
     objectPrivilegeType -> NAME                : unwrap_2_list('$1').
     objectPrivilegeType -> NAME NAME           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> NAME NAME   NAME    : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     objectPrivilegeType -> ON   COMMIT REFRESH : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
 
Old: objectPrivilegeType -> INDEX          : unwrap_2_list('$1').
     objectPrivilegeType -> NAME           : unwrap_2_list('$1').
     objectPrivilegeType -> NAME NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> NAME NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
```

- **plsqlPackageSource**

```
New: plsqlPackageSource ->          NAME                                               as_is                          END      : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is                          END NAME : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is MAN_PAGE                 END      : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is MAN_PAGE                 END NAME : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is                          END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is                          END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE                 END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE                 END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is                          END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is                          END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is MAN_PAGE                 END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is MAN_PAGE                 END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is                          END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is                          END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE                 END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE                 END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is                          END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is                          END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is MAN_PAGE                 END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is MAN_PAGE                 END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is                          END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is                          END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE                 END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE                 END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is                          END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is                          END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is MAN_PAGE                 END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is MAN_PAGE                 END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is                          END      : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is                          END NAME : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE                 END      : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE                 END NAME : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$6', ...
 
Old: plsqlPackageSource ->          NAME                                               as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME                                               as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$2', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause                                 as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME                                               as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$6', ...
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$6', ...
```

- **plsqlUnit**

```
New: plsqlUnit ->                createPackage : #{plsqlUnit => #{                         createPackage@ => '$1'}}.
     plsqlUnit -> sqlplusCommand createPackage : #{plsqlUnit => #{sqlplusCommand@ => '$1', createPackage@ => '$2'}}.
      
Old: plsqlUnit -> createPackage : #{plsqlUnit => #{createPackage@ => '$1'}}.
```

- **sqlplusCommand**

```
New: sqlplusCommand -> SET DEFINE OFF ';' : #{sqlplusCommand => lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')])}.
     sqlplusCommand -> SET DEFINE ON  ';' : #{sqlplusCommand => lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')])}.
      
Old: n/a
```

- **systemPrivilegeType**

```
New: systemPrivilegeType -> CREATE ANY       NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE NAME                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE NAME      NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE PROCEDURE           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TABLE               : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TRIGGER             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TYPE                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> NAME                       : unwrap_2_list('$1').
     systemPrivilegeType -> NAME   ANY       NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3'), " ", unwrap_2_list('$4')]).
     systemPrivilegeType -> NAME   ANY       PROCEDURE : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       TABLE     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       TRIGGER   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       TYPE      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   NAME                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> NAME   NAME      NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   NAME      NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3'), " ", unwrap_2_list('$4')]).
     systemPrivilegeType -> SET    CONTAINER           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
      
Old: systemPrivilegeType -> CREATE ANY       NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE NAME                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE NAME      NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE PROCEDURE           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TABLE               : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TRIGGER             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TYPE                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> NAME                       : unwrap_2_list('$1').
     systemPrivilegeType -> NAME   ANY       NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3'), " ", unwrap_2_list('$4')]).
     systemPrivilegeType -> NAME   ANY       PROCEDURE : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       TABLE     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       TRIGGER   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       TYPE      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   NAME                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> NAME   NAME      NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   NAME      NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3'), " ", unwrap_2_list('$4')]).
```

----------

## Version 1.2.0

Release Date: 17.02.2019

### Grammar changes

- **assocArrayTypeDef**

```
New: assocArrayTypeDef -> TABLE OF dataType_1                               : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}}}.
     assocArrayTypeDef -> TABLE OF dataType_1           INDEX BY dataType_2 : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_1           INDEX BY dataType_3 : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_1 NOT NULLX                     : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_1 NOT NULLX INDEX BY dataType_2 : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_1 NOT NULLX INDEX BY dataType_3 : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_2                               : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}}}.
     assocArrayTypeDef -> TABLE OF dataType_2           INDEX BY dataType_2 : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_2           INDEX BY dataType_3 : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_2 NOT NULLX                     : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_2 NOT NULLX INDEX BY dataType_2 : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
     assocArrayTypeDef -> TABLE OF dataType_2 NOT NULLX INDEX BY dataType_3 : #{assocArrayTypeDef => #{dataTypeTable@ => #{dataTypeTable => "table of", dataType@ => '$3'}, ...
 
Old: n/a
```

- **collectionTypeDefinition**

```
New: collectionTypeDefinition -> TYPE NAME IS assocArrayTypeDef ';' : #{type => "CollectionType", ...
     collectionTypeDefinition -> TYPE NAME IS varrayTypeDef     ';' : #{type => "CollectionType", ...
 
Old: n/a
```

- **constantDeclaration**

```
New: constantDeclaration -> NAME CONSTANT dataType_1           default ';' : #{type => "Constant", ...
     constantDeclaration -> NAME CONSTANT dataType_1 NOT NULLX default ';' : #{type => "Constant", ...
     constantDeclaration -> NAME CONSTANT dataType_2           default ';' : #{type => "Constant", ...
     constantDeclaration -> NAME CONSTANT dataType_2 NOT NULLX default ';' : #{type => "Constant", ...
 
Old: n/a
```

- **dataType**

```
New: n/a
 
Old: dataType -> BFILE                                                            : #{dataType => #{class@ => sql, ...
     dataType -> BINARY_DOUBLE                                                    : #{dataType => #{class@ => sql, ...
     dataType -> BINARY_FLOAT                                                     : #{dataType => #{class@ => sql, ...
     dataType -> BINARY_INTEGER                                                   : #{dataType => #{class@ => plsql, ...
     dataType -> BLOB                                                             : #{dataType => #{class@ => sql, ...
     dataType -> BOOLEAN                                                          : #{dataType => #{class@ => plsql, ...
     dataType -> CHAR                                                             : #{dataType => #{class@ => sql, ...
     dataType -> CHAR          '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> CHAR          '(' INTNUM     BYTE   ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> CHAR          '(' INTNUM     CHAR   ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> CLOB                                                             : #{dataType => #{class@ => sql, ...
     dataType -> DATE                                                             : #{dataType => #{class@ => sql, ...
     dataType -> FLOAT                                                            : #{dataType => #{class@ => sql, ...
     dataType -> FLOAT         '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> INTERVAL DAY                            TO SECOND                : #{dataType => #{class@ => sql, ...
     dataType -> INTERVAL DAY  '(' INTNUM            ')' TO SECOND                : #{dataType => #{class@ => sql, ...
     dataType -> INTERVAL DAY                            TO SECOND '(' INTNUM ')' : #{dataType => #{class@ => sql, ...
     dataType -> INTERVAL DAY  '(' INTNUM            ')' TO SECOND '(' INTNUM ')' : #{dataType => #{class@ => sql, ...
     dataType -> INTERVAL YEAR                           TO MONTH                 : #{dataType => #{class@ => sql, ...
     dataType -> INTERVAL YEAR '(' INTNUM            ')' TO MONTH                 : #{dataType => #{class@ => sql, ...
     dataType -> LONG RAW                                                         : #{dataType => #{class@ => sql, ...
     dataType -> NAME                                                             : #{dataType => #{class@ => user_defined, ...
     dataType -> NAME                   '%ROWTYPE'                                : #{dataType => #{class@ => user_defined, ...
     dataType -> NAME                   '%TYPE'                                   : #{dataType => #{class@ => user_defined, ...
     dataType -> NAME '.' NAME                                                    : #{dataType => #{class@ => user_defined, ...
     dataType -> NAME '.' NAME          '%TYPE'                                   : #{dataType => #{class@ => user_defined, ...
     dataType -> NAME '.' NAME '.' NAME                                           : #{dataType => #{class@ => user_defined, ...
     dataType -> NAME '.' NAME '.' NAME '%TYPE'                                   : #{dataType => #{class@ => user_defined, ...
     dataType -> NCHAR         '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> NCLOB                                                            : #{dataType => #{class@ => sql, ...
     dataType -> NUMBER                                                           : #{dataType => #{class@ => sql, ...
     dataType -> NUMBER        '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> NUMBER        '(' INTNUM ',' INTNUM ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> NVARCHAR2     '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> PLS_INTEGER                                                      : #{dataType => #{class@ => plsql, ...
     dataType -> RAW           '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> REF CURSOR                                                       : #{dataType => #{class@ => plsql, ...
     dataType -> ROWID                                                            : #{dataType => #{class@ => sql, ...
     dataType -> TIMESTAMP                                                        : #{dataType => #{class@ => sql, ...
     dataType -> TIMESTAMP                               WITH       TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType -> TIMESTAMP                               WITH LOCAL TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType -> TIMESTAMP     '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> TIMESTAMP     '(' INTNUM            ')' WITH       TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType -> TIMESTAMP     '(' INTNUM            ')' WITH LOCAL TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType -> UROWID                                                           : #{dataType => #{class@ => sql, ...
     dataType -> UROWID        '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> VARCHAR2                                                         : #{dataType => #{class@ => sql, ...
     dataType -> VARCHAR2      '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> VARCHAR2      '(' INTNUM BYTE       ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> VARCHAR2      '(' INTNUM CHAR       ')'                          : #{dataType => #{class@ => sql, ...
     dataType -> XMLTYPE                                                          : #{dataType => #{class@ => sql, ...
```

- **dataType_1**

```
New: dataType_1 -> BFILE                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> BINARY_DOUBLE                                                    : #{dataType => #{class@ => sql, ...
     dataType_1 -> BINARY_FLOAT                                                     : #{dataType => #{class@ => sql, ...
     dataType_1 -> BLOB                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> BOOLEAN                                                          : #{dataType => #{class@ => plsql, ...
     dataType_1 -> CHAR                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM     BYTE   ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CHAR          '(' INTNUM     CHAR   ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> CLOB                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> DATE                                                             : #{dataType => #{class@ => sql, ...
     dataType_1 -> FLOAT                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> FLOAT         '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY                            TO SECOND                : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY  '(' INTNUM            ')' TO SECOND                : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY                            TO SECOND '(' INTNUM ')' : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL DAY  '(' INTNUM            ')' TO SECOND '(' INTNUM ')' : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL YEAR                           TO MONTH                 : #{dataType => #{class@ => sql, ...
     dataType_1 -> INTERVAL YEAR '(' INTNUM            ')' TO MONTH                 : #{dataType => #{class@ => sql, ...
     dataType_1 -> LONG RAW                                                         : #{dataType => #{class@ => sql, ...
     dataType_1 -> NAME                                                             : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NAME '.' NAME                                                    : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NAME '.' NAME '.' NAME                                           : #{dataType => #{class@ => user_defined, ...
     dataType_1 -> NCHAR         '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NCLOB                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER                                                           : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER        '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NUMBER        '(' INTNUM ',' INTNUM ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> NVARCHAR2     '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> RAW           '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> REF CURSOR                                                       : #{dataType => #{class@ => plsql, ...
     dataType_1 -> ROWID                                                            : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                                                        : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                               WITH       TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP                               WITH LOCAL TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')' WITH       TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> TIMESTAMP     '(' INTNUM            ')' WITH LOCAL TIME ZONE     : #{dataType => #{class@ => sql, ...
     dataType_1 -> UROWID                                                           : #{dataType => #{class@ => sql, ...
     dataType_1 -> UROWID        '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2                                                         : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2      '(' INTNUM BYTE       ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> VARCHAR2      '(' INTNUM CHAR       ')'                          : #{dataType => #{class@ => sql, ...
     dataType_1 -> XMLTYPE                                                          : #{dataType => #{class@ => sql, ...
 
Old: n/a
```

- **dataType_2**

```
New: dataType_2 -> BINARY_INTEGER                                                   : #{dataType => #{class@ => plsql, ...
     dataType_2 -> NAME                   '%ROWTYPE'                                : #{dataType => #{class@ => user_defined, ...
     dataType_2 -> NAME                   '%TYPE'                                   : #{dataType => #{class@ => user_defined, ...
     dataType_2 -> NAME '.' NAME          '%ROWTYPE'                                : #{dataType => #{class@ => user_defined, ...
     dataType_2 -> NAME '.' NAME          '%TYPE'                                   : #{dataType => #{class@ => user_defined, ...
     dataType_2 -> NAME '.' NAME '.' NAME '%TYPE'                                   : #{dataType => #{class@ => user_defined, ...
     dataType_2 -> PLS_INTEGER                                                      : #{dataType => #{class@ => plsql, ...
     dataType_2 -> VARCHAR2      '(' INTNUM            ')'                          : #{dataType => #{class@ => sql, ...
 
Old: n/a
```

- **dataType_3**

```
New: dataType_3 -> LONG                                                             : #{dataType => #{class@ => sql, ...
 
Old: n/a
```

- **exceptionDeclaration**

```
New: exceptionDeclaration -> NAME EXCEPTION ';' : #{type => "Exception", ...
 
Old: n/a
```

- **fieldDefinition**

```
New: fieldDefinition -> NAME dataType_1                   : #{fieldDefinition => #{name@ => unwrap_2_list('$1'), ...
     fieldDefinition -> NAME dataType_2                   : #{fieldDefinition => #{name@ => unwrap_2_list('$1'), ...
     fieldDefinition -> NAME dataType_1           default : #{fieldDefinition => #{name@ => unwrap_2_list('$1'), ...
     fieldDefinition -> NAME dataType_2           default : #{fieldDefinition => #{name@ => unwrap_2_list('$1'), ...
     fieldDefinition -> NAME dataType_1 NOT NULLX default : #{fieldDefinition => #{name@ => unwrap_2_list('$1'), ...
     fieldDefinition -> NAME dataType_2 NOT NULLX default : #{fieldDefinition => #{name@ => unwrap_2_list('$1'), ...
 
Old: n/a
```

- **fieldDefinitionCommaList**

```
New: fieldDefinitionCommaList -> fieldDefinition                              : ['$1'].
     fieldDefinitionCommaList -> fieldDefinition ',' fieldDefinitionCommaList : ['$1' | '$3'].
 
Old: n/a
```

- **functionHeading**

```
New: functionHeading -> FUNCTION nameExtended                                       RETURN dataType_1 : #{functionHeading => #{name@ => '$2', ...
     functionHeading -> FUNCTION nameExtended                                       RETURN dataType_2 : #{functionHeading => #{name@ => '$2', ...
     functionHeading -> FUNCTION nameExtended '(' parameterDeclarationCommaList ')' RETURN dataType_1 : #{functionHeading => #{name@ => '$2', ...
     functionHeading -> FUNCTION nameExtended '(' parameterDeclarationCommaList ')' RETURN dataType_2 : #{functionHeading => #{name@ => '$2', ...
 
Old: functionHeading -> FUNCTION NAME                                       RETURN dataType : #{functionHeading => #{name@ => unwrap_2_list('$2'), ...
     functionHeading -> FUNCTION NAME '(' parameterDeclarationCommaList ')' RETURN dataType : #{functionHeading => #{name@ => unwrap_2_list('$2'), ...
```

- **itemDeclaration**

```
New: itemDeclaration -> constantDeclaration  : '$1'.
     itemDeclaration -> exceptionDeclaration : '$1'.
     itemDeclaration -> variableDeclaration  : '$1'.
 
Old: n/a
```

- **nameExtended**

```
New: nameExtended -> API_GROUP : "api_group".
     nameExtended -> FALSE     : "false".
     nameExtended -> NAME      : unwrap_2_list('$1').
     nameExtended -> TRUE      : "true".
 
Old: n/a
```

- **objectPrivilegeType**

```
New: objectPrivilegeType -> INDEX          : unwrap_2_list('$1').
     objectPrivilegeType -> NAME           : unwrap_2_list('$1').
     objectPrivilegeType -> NAME NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> NAME NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
 
Old: objectPrivilegeType -> NAME           : unwrap_2_list('$1').
     objectPrivilegeType -> NAME NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> NAME NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
```

- **packageItem**

```
New: packageItem -> itemDeclaration             : '$1'.
     packageItem -> packageFunctionDeclaration  : '$1'.
     packageItem -> packageProcedureDeclaration : '$1'.
     packageItem -> typeDefinition              : '$1'.
 
Old: packageItem -> packageFunctionDeclaration  : '$1'.
     packageItem -> packageProcedureDeclaration : '$1'.
```

- **parameterDeclaration**

```
New: parameterDeclaration -> NAME               dataType_1         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME               dataType_1 default : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME               dataType_2         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME               dataType_2 default : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN            dataType_1         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN            dataType_1 default : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN            dataType_2         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN            dataType_2 default : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME    OUT        dataType_1         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME    OUT        dataType_2         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME    OUT NOCOPY dataType_1         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME    OUT NOCOPY dataType_2         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN OUT        dataType_1         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN OUT        dataType_2         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN OUT NOCOPY dataType_1         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN OUT NOCOPY dataType_2         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
 
Old: parameterDeclaration -> NAME               dataType         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME               dataType default : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN            dataType         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN            dataType default : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME    OUT        dataType         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME    OUT NOCOPY dataType         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN OUT        dataType         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
     parameterDeclaration -> NAME IN OUT NOCOPY dataType         : #{parameterDeclaration => #{name@ => unwrap_2_list('$1'), ...
```

- **recordTypeDefinition**

```
New: recordTypeDefinition -> TYPE NAME IS RECORD '(' fieldDefinitionCommaList ')' ';' : #{type => "RecordType", ...
 
Old: n/a
```

- **refCursorTypeDefinition**

```
New: refCursorTypeDefinition -> TYPE NAME IS REF CURSOR RETURN NAME                              ';' : #{type => "RefCursorType", ...
     refCursorTypeDefinition -> TYPE NAME IS REF CURSOR RETURN NAME                   '%ROWTYPE' ';' : #{type => "RefCursorType", ...
     refCursorTypeDefinition -> TYPE NAME IS REF CURSOR RETURN NAME                   '%TYPE'    ';' : #{type => "RefCursorType", ...
     refCursorTypeDefinition -> TYPE NAME IS REF CURSOR RETURN NAME '.' NAME          '%ROWTYPE' ';' : #{type => "RefCursorType", ...
     refCursorTypeDefinition -> TYPE NAME IS REF CURSOR RETURN NAME '.' NAME          '%TYPE'    ';' : #{type => "RefCursorType", ...
     refCursorTypeDefinition -> TYPE NAME IS REF CURSOR RETURN NAME '.' NAME '.' NAME '%TYPE'    ';' : #{type => "RefCursorType", ...
 
Old: n/a
```

- **subtypeDefinition**

```
New: subtypeDefinition -> SUBTYPE NAME IS dataType_1           ';' : #{type => "Subtype", ...
     subtypeDefinition -> SUBTYPE NAME IS dataType_2           ';' : #{type => "Subtype", ...
     subtypeDefinition -> SUBTYPE NAME IS dataType_1 NOT NULLX ';' : #{type => "Subtype", ...
     subtypeDefinition -> SUBTYPE NAME IS dataType_2 NOT NULLX ';' : #{type => "Subtype", ...
 
Old: n/a
```

- **typeDefinition**

```
New: typeDefinition -> collectionTypeDefinition : '$1'.
     typeDefinition -> recordTypeDefinition     : '$1'.
     typeDefinition -> refCursorTypeDefinition  : '$1'.
     typeDefinition -> subtypeDefinition        : '$1'.
 
Old: n/a
```

- **variableDeclaration**

```
New: variableDeclaration -> NAME dataType_1                   ';' : #{type => "Variable", ...
     variableDeclaration -> NAME dataType_1           default ';' : #{type => "Variable", ...
     variableDeclaration -> NAME dataType_1 NOT NULLX         ';' : #{type => "Variable", ...
     variableDeclaration -> NAME dataType_1 NOT NULLX default ';' : #{type => "Variable", ...
     variableDeclaration -> NAME dataType_2                   ';' : #{type => "Variable", ...
     variableDeclaration -> NAME dataType_2           default ';' : #{type => "Variable", ...
     variableDeclaration -> NAME dataType_2 NOT NULLX         ';' : #{type => "Variable", ...
     variableDeclaration -> NAME dataType_2 NOT NULLX default ';' : #{type => "Variable", ...
 
Old: n/a
```

- **varrayTypeDef**

```
New: varrayTypeDef -> ARRAY         '(' INTNUM ')' OF dataType_1           : #{varrayTypeDef => #{type@ => #{varrayType => "array"}, ...
     varrayTypeDef -> ARRAY         '(' INTNUM ')' OF dataType_2           : #{varrayTypeDef => #{type@ => #{varrayType => "array"}, ...
     varrayTypeDef -> ARRAY         '(' INTNUM ')' OF dataType_1 NOT NULLX : #{varrayTypeDef => #{type@ => #{varrayType => "array"}, ...
     varrayTypeDef -> ARRAY         '(' INTNUM ')' OF dataType_2 NOT NULLX : #{varrayTypeDef => #{type@ => #{varrayType => "array"}, ...
     varrayTypeDef -> VARRAY        '(' INTNUM ')' OF dataType_1           : #{varrayTypeDef => #{type@ => #{varrayType => "varray"}, ...
     varrayTypeDef -> VARRAY        '(' INTNUM ')' OF dataType_2           : #{varrayTypeDef => #{type@ => #{varrayType => "varray"}, ...
     varrayTypeDef -> VARRAY        '(' INTNUM ')' OF dataType_1 NOT NULLX : #{varrayTypeDef => #{type@ => #{varrayType => "varray"}, ...
     varrayTypeDef -> VARRAY        '(' INTNUM ')' OF dataType_2 NOT NULLX : #{varrayTypeDef => #{type@ => #{varrayType => "varray"}, ...
     varrayTypeDef -> VARYING ARRAY '(' INTNUM ')' OF dataType_1           : #{varrayTypeDef => #{type@ => #{varrayType => "varying array"}, ...
     varrayTypeDef -> VARYING ARRAY '(' INTNUM ')' OF dataType_2           : #{varrayTypeDef => #{type@ => #{varrayType => "varying array"}, ...
     varrayTypeDef -> VARYING ARRAY '(' INTNUM ')' OF dataType_1 NOT NULLX : #{varrayTypeDef => #{type@ => #{varrayType => "varying array"}, ...
     varrayTypeDef -> VARYING ARRAY '(' INTNUM ')' OF dataType_2 NOT NULLX : #{varrayTypeDef => #{type@ => #{varrayType => "varying array"}, ...
 
Old: n/a
```

----------

## Version 1.1.0

Release Date: 28.11.2018

### Grammar changes

- **objectPrivilegeType**

```
New: objectPrivilegeType -> NAME           : unwrap_2_list('$1').
     objectPrivilegeType -> NAME NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> NAME NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
 
Old: objectPrivilegeType -> ALTER                     : unwrap_2_list('$1').
     objectPrivilegeType -> DEBUG                     : unwrap_2_list('$1').
     objectPrivilegeType -> DELETE                    : unwrap_2_list('$1').
     objectPrivilegeType -> EXECUTE                   : unwrap_2_list('$1').
     objectPrivilegeType -> FLASHBACK ARCHIVE         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> INDEX                     : unwrap_2_list('$1').
     objectPrivilegeType -> INHERIT PRIVILEGES        : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> INHERIT REMOTE PRIVILEGES : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     objectPrivilegeType -> INSERT                    : unwrap_2_list('$1').
     objectPrivilegeType -> KEEP SEQUENCE             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> MERGE VIEW                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> ON COMMIT REFRESH         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     objectPrivilegeType -> QUERY REWRITE             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> READ                      : unwrap_2_list('$1').
     objectPrivilegeType -> REFERENCES                : unwrap_2_list('$1').
     objectPrivilegeType -> SELECT                    : unwrap_2_list('$1').
     objectPrivilegeType -> TRANSLATE SQL             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     objectPrivilegeType -> UNDER                     : unwrap_2_list('$1').
     objectPrivilegeType -> UPDATE                    : unwrap_2_list('$1').
     objectPrivilegeType -> USE                       : unwrap_2_list('$1').
     objectPrivilegeType -> WRITE                     : unwrap_2_list('$1').
```

- **packageFunctionDeclaration**

```
New: packageFunctionDeclaration ->                                        functionHeading                                                  ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1'}}.
     packageFunctionDeclaration ->                                        functionHeading                                         MAN_PAGE ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1',
                                                                                                                                                                                    man_page@ => unwrap_2_list('$2')}}.
     packageFunctionDeclaration ->                                        functionHeading packageFunctionDeclarationAttributeList          ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1',
                                                                                                                                                                                    packageFunctionDeclarationAttributeList@ => '$2'}}.
     packageFunctionDeclaration ->                                        functionHeading packageFunctionDeclarationAttributeList MAN_PAGE ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1',
                                                                                                                                                                                    man_page@ => unwrap_2_list('$3'),
                                                                                                                                                                                    packageFunctionDeclarationAttributeList@ => '$2'}}.
     packageFunctionDeclaration ->                     functionAnnotation functionHeading                                                  ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                                                    functionHeading@ => '$2'}}.
     packageFunctionDeclaration ->                     functionAnnotation functionHeading                                         MAN_PAGE ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                                                    man_page@ => unwrap_2_list('$3'),
                                                                                                                                                                                    functionHeading@ => '$2'}}.
     packageFunctionDeclaration ->                     functionAnnotation functionHeading packageFunctionDeclarationAttributeList          ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                                                    functionHeading@ => '$2',
                                                                                                                                                                                    packageFunctionDeclarationAttributeList@ => '$3'}}.
     packageFunctionDeclaration ->                     functionAnnotation functionHeading packageFunctionDeclarationAttributeList MAN_PAGE ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                                                    functionHeading@ => '$2',
                                                                                                                                                                                    man_page@ => unwrap_2_list('$4'),
                                                                                                                                                                                    packageFunctionDeclarationAttributeList@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation                    functionHeading                                                  ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                                    functionHeading@ => '$2'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation                    functionHeading                                         MAN_PAGE ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                                    man_page@ => unwrap_2_list('$3'),
                                                                                                                                                                                    functionHeading@ => '$2'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation                    functionHeading packageFunctionDeclarationAttributeList          ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                                    functionHeading@ => '$2',
                                                                                                                                                                                    packageFunctionDeclarationAttributeList@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation                    functionHeading packageFunctionDeclarationAttributeList MAN_PAGE ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                                    functionHeading@ => '$2',
                                                                                                                                                                                    man_page@ => unwrap_2_list('$4'),
                                                                                                                                                                                    packageFunctionDeclarationAttributeList@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation functionAnnotation functionHeading                                                  ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                                    functionAnnotation@ => '$2',
                                                                                                                                                                                    functionHeading@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation functionAnnotation functionHeading                                         MAN_PAGE ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                                    functionAnnotation@ => '$2',
                                                                                                                                                                                    functionHeading@ => '$3',
                                                                                                                                                                                    man_page@ => unwrap_2_list('$4')}}.
     packageFunctionDeclaration -> apiHiddenAnnotation functionAnnotation functionHeading packageFunctionDeclarationAttributeList          ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                                    functionAnnotation@ => '$2',
                                                                                                                                                                                    functionHeading@ => '$3',
                                                                                                                                                                                    packageFunctionDeclarationAttributeList@ => '$4'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation functionAnnotation functionHeading packageFunctionDeclarationAttributeList MAN_PAGE ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                                    functionAnnotation@ => '$2',
                                                                                                                                                                                    functionHeading@ => '$3',
                                                                                                                                                                                    man_page@ => unwrap_2_list('$5'),
                                                                                                                                                                                    packageFunctionDeclarationAttributeList@ => '$4'}}.
 
Old: packageFunctionDeclaration ->                                        functionHeading                                         ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1'}}.
     packageFunctionDeclaration ->                                        functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1',
                                                                                                                                                                           packageFunctionDeclarationAttributeList@ => '$2'}}.
     packageFunctionDeclaration ->                     functionAnnotation functionHeading                                         ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                                           functionHeading@ => '$2'}}.
     packageFunctionDeclaration ->                     functionAnnotation functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                                           functionHeading@ => '$2',
                                                                                                                                                                           packageFunctionDeclarationAttributeList@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation                    functionHeading                                         ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                           functionHeading@ => '$2'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation                    functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                           functionHeading@ => '$2',
                                                                                                                                                                           packageFunctionDeclarationAttributeList@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation functionAnnotation functionHeading                                         ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                           functionAnnotation@ => '$2',
                                                                                                                                                                           functionHeading@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation functionAnnotation functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                           functionAnnotation@ => '$2',
                                                                                                                                                                           functionHeading@ => '$3',
                                                                                                                                                                           packageFunctionDeclarationAttributeList@ => '$4'}}.
```

- **packageItem**

```
New: packageItem -> packageFunctionDeclaration  : '$1'.
     packageItem -> packageProcedureDeclaration : '$1'.
 
Old: packageItem -> packageFunctionDeclaration           : #{packageItem  => #{packageFunctionDeclaration@ => '$1'}}.
     packageItem -> packageFunctionDeclaration  MAN_PAGE : #{packageItem  => #{man_page@ => unwrap_2_list('$2'),
                                                                               packageFunctionDeclaration@ => '$1'}}.
     packageItem -> packageProcedureDeclaration          : #{packageItem  => #{packageProcedureDeclaration@ => '$1'}}.
     packageItem -> packageProcedureDeclaration MAN_PAGE : #{packageItem  => #{man_page@ => unwrap_2_list('$2'),
                                                                               packageProcedureDeclaration@ => '$1'}}.
```

- **packageProcedureDeclaration**

```
New: packageProcedureDeclaration ->                                         procedureHeading                             ';' : #{packageProcedureDeclaration  => #{procedureHeading@ => '$1'}}.
     packageProcedureDeclaration ->                                         procedureHeading                    MAN_PAGE ';' : #{packageProcedureDeclaration  => #{man_page@ => unwrap_2_list('$2'),
                                                                                                                                                                   procedureHeading@ => '$1'}}.
     packageProcedureDeclaration ->                                         procedureHeading accessibleByClause          ';' : #{packageProcedureDeclaration  => #{accessibleByClause@ => '$2',
                                                                                                                                                                   procedureHeading@ => '$1'}}.
     packageProcedureDeclaration ->                                         procedureHeading accessibleByClause MAN_PAGE ';' : #{packageProcedureDeclaration  => #{accessibleByClause@ => '$2',
                                                                                                                                                                   man_page@ => unwrap_2_list('$3'),
                                                                                                                                                                   procedureHeading@ => '$1'}}.
     packageProcedureDeclaration ->                     procedureAnnotation procedureHeading                             ';' : #{packageProcedureDeclaration  => #{procedureAnnotation@ => '$1',
                                                                                                                                                                   procedureHeading@ => '$2'}}.
     packageProcedureDeclaration ->                     procedureAnnotation procedureHeading                    MAN_PAGE ';' : #{packageProcedureDeclaration  => #{man_page@ => unwrap_2_list('$3'),
                                                                                                                                                                   procedureAnnotation@ => '$1',
                                                                                                                                                                   procedureHeading@ => '$2'}}.
     packageProcedureDeclaration ->                     procedureAnnotation procedureHeading accessibleByClause          ';' : #{packageProcedureDeclaration  => #{accessibleByClause@ => '$3',
                                                                                                                                                                   procedureAnnotation@ => '$1',
                                                                                                                                                                   procedureHeading@ => '$2'}}.
     packageProcedureDeclaration ->                     procedureAnnotation procedureHeading accessibleByClause MAN_PAGE ';' : #{packageProcedureDeclaration  => #{accessibleByClause@ => '$3',
                                                                                                                                                                   man_page@ => unwrap_2_list('$4'),
                                                                                                                                                                   procedureAnnotation@ => '$1',
                                                                                                                                                                   procedureHeading@ => '$2'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation                     procedureHeading                             ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                   procedureHeading@ => '$2'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation                     procedureHeading                    MAN_PAGE ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                   man_page@ => unwrap_2_list('$3'),
                                                                                                                                                                   procedureHeading@ => '$2'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation                     procedureHeading accessibleByClause          ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                   procedureHeading@ => '$2',
                                                                                                                                                                   accessibleByClause@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation                     procedureHeading accessibleByClause MAN_PAGE ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                   man_page@ => unwrap_2_list('$4'),
                                                                                                                                                                   procedureHeading@ => '$2',
                                                                                                                                                                   accessibleByClause@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation procedureAnnotation procedureHeading                             ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                   procedureAnnotation@ => '$2',
                                                                                                                                                                   procedureHeading@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation procedureAnnotation procedureHeading                    MAN_PAGE ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                   man_page@ => unwrap_2_list('$4'),
                                                                                                                                                                   procedureAnnotation@ => '$2',
                                                                                                                                                                   procedureHeading@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation procedureAnnotation procedureHeading accessibleByClause          ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                   procedureAnnotation@ => '$2',
                                                                                                                                                                   procedureHeading@ => '$3',
                                                                                                                                                                   accessibleByClause@ => '$4'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation procedureAnnotation procedureHeading accessibleByClause MAN_PAGE ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                   man_page@ => unwrap_2_list('$5'),
                                                                                                                                                                   procedureAnnotation@ => '$2',
                                                                                                                                                                   procedureHeading@ => '$3',
                                                                                                                                                                   accessibleByClause@ => '$4'}}.
 
Old: packageProcedureDeclaration ->                                         procedureHeading                    ';' : #{packageProcedureDeclaration  => #{procedureHeading@ => '$1'}}.
     packageProcedureDeclaration ->                                         procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{procedureHeading@ => '$1',
                                                                                                                                                          accessibleByClause@ => '$2'}}.
     packageProcedureDeclaration ->                     procedureAnnotation procedureHeading                    ';' : #{packageProcedureDeclaration  => #{procedureAnnotation@ => '$1',
                                                                                                                                                          procedureHeading@ => '$2'}}.
     packageProcedureDeclaration ->                     procedureAnnotation procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{procedureAnnotation@ => '$1',
                                                                                                                                                          procedureHeading@ => '$2',
                                                                                                                                                          accessibleByClause@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation                     procedureHeading                    ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                          procedureHeading@ => '$2'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation                     procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                          procedureHeading@ => '$2',
                                                                                                                                                          accessibleByClause@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation procedureAnnotation procedureHeading                    ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                          procedureAnnotation@ => '$2',
                                                                                                                                                          procedureHeading@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation procedureAnnotation procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                          procedureAnnotation@ => '$2',
                                                                                                                                                          procedureHeading@ => '$3',
                                                                                                                                                          accessibleByClause@ => '$4'}}.
```

- **pipelinedClause**

```
New: pipelinedClause -> PIPELINED                                       : #{pipelinedClause => #{}}.
     pipelinedClause -> PIPELINED                   USING          NAME : #{pipelinedClause => #{implementationPackage@ => unwrap_2_list('$3')}}.
     pipelinedClause -> PIPELINED                   USING NAME '.' NAME : #{pipelinedClause => #{implementationPackage@ => lists:append([unwrap_2_list('$3'), ".", unwrap_2_list('$5')])}}.
     pipelinedClause -> PIPELINED ROW   POLYMORPHIC USING          NAME : #{pipelinedClause => #{type@ => unwrap_2_list('$2'),
                                                                                                 implementationPackage@ => unwrap_2_list('$5')}}.
     pipelinedClause -> PIPELINED ROW   POLYMORPHIC USING NAME '.' NAME : #{pipelinedClause => #{type@ => unwrap_2_list('$2'),
                                                                                                 implementationPackage@ => lists:append([unwrap_2_list('$5'), ".", unwrap_2_list('$7')])}}.
     pipelinedClause -> PIPELINED TABLE POLYMORPHIC USING          NAME : #{pipelinedClause => #{type@ => unwrap_2_list('$2'),
                                                                                                 implementationPackage@ => unwrap_2_list('$5')}}.
     pipelinedClause -> PIPELINED TABLE POLYMORPHIC USING NAME '.' NAME : #{pipelinedClause => #{type@ => unwrap_2_list('$2'),
                                                                                                 implementationPackage@ => lists:append([unwrap_2_list('$5'), ".", unwrap_2_list('$7')])}}.
 
Old: pipelinedClause -> PIPELINED                   USING          NAME : #{pipelinedClause => #{implementationPackage@ => unwrap_2_list('$3')}}.
     pipelinedClause -> PIPELINED                   USING NAME '.' NAME : #{pipelinedClause => #{implementationPackage@ => lists:append([unwrap_2_list('$3'), ".", unwrap_2_list('$5')])}}.
     pipelinedClause -> PIPELINED ROW   POLYMORPHIC USING          NAME : #{pipelinedClause => #{type@ => unwrap_2_list('$2'),
                                                                                                 implementationPackage@ => unwrap_2_list('$5')}}.
     pipelinedClause -> PIPELINED ROW   POLYMORPHIC USING NAME '.' NAME : #{pipelinedClause => #{type@ => unwrap_2_list('$2'),
                                                                                                 implementationPackage@ => lists:append([unwrap_2_list('$5'), ".", unwrap_2_list('$7')])}}.
     pipelinedClause -> PIPELINED TABLE POLYMORPHIC USING          NAME : #{pipelinedClause => #{type@ => unwrap_2_list('$2'),
                                                                                                 implementationPackage@ => unwrap_2_list('$5')}}.
     pipelinedClause -> PIPELINED TABLE POLYMORPHIC USING NAME '.' NAME : #{pipelinedClause => #{type@ => unwrap_2_list('$2'),
                                                                                                 implementationPackage@ => lists:append([unwrap_2_list('$5'), ".", unwrap_2_list('$7')])}}.
```

- **systemPrivilegeType**

```
New: systemPrivilegeType -> CREATE ANY       NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE NAME                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE NAME      NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE PROCEDURE           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TABLE               : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TRIGGER             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TYPE                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> NAME                       : unwrap_2_list('$1').
     systemPrivilegeType -> NAME   ANY       NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   ANY       NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3'), " ", unwrap_2_list('$4')]).
     systemPrivilegeType -> NAME   ANY       TABLE     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   NAME                : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> NAME   NAME      NAME      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> NAME   NAME      NAME NAME : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3'), " ", unwrap_2_list('$4')]).
 
Old: systemPrivilegeType -> ALTER ANY ROLE         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> ALTER DATABASE         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> ALTER PROFILE          : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> ALTER SESSION          : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> ALTER SYSTEM           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> ALTER USER             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE ANY CONTEXT     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE ANY CREDENTIAL  : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE ANY DIRECTORY   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE CREDENTIAL      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE EXTERNAL JOB    : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE JOB             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE PROCEDURE       : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE PROFILE         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE ROLE            : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE SEQUENCE        : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE SESSION         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TABLE           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TRIGGER         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TYPE            : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE USER            : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE VIEW            : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> DROP ANY DIRECTORY     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> DROP ANY ROLE          : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> DROP PROFILE           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> DROP USER              : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> FLASHBACK ANY TABLE    : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> GRANT ANY PRIVILEGE    : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> GRANT ANY ROLE         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> INHERIT ANY PRIVILEGES : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SELECT ANY DIRECTORY   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SELECT ANY TABLE       : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SET CONTAINER          : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> SYSDBA                 : unwrap_2_list('$1').
     systemPrivilegeType -> UNLIMITED TABLESPACE   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
```

----------

Release Date: 31.08.2018

### Grammar changes

- **apiGroupAnnotation**

```
New: apiGroupAnnotation -> '--<>' API_GROUP '=' NAME : #{apiGroupAnnotation => #{apiGroup@ => unwrap_2_list('$4'),
                                                                                 type@ => unwrap_2_list('$2')}}.
 
Old: n/a
```

- **apiHiddenAnnotation**

```
New: apiHiddenAnnotation -> '--<>' API_HIDDEN '=' TRUE : #{apiHiddenAnnotation => #{apiHidden@ => unwrap_2_list('$4'),
                                                                                    type@ => unwrap_2_list('$2')}}.
 
Old: n/a
```

- **functionAnnotation**

```
New: functionAnnotation -> privilegeAnnotationList : #{functionAnnotation => #{privilegeAnnotationList@ => '$1'}}.
 
Old: functionAnnotation -> functionLegacyAnnotation                         : #{functionAnnotation => #{functionLegacyAnnotation@ => '$1'}}.
     functionAnnotation -> functionLegacyAnnotation privilegeAnnotationList : #{functionAnnotation => #{functionLegacyAnnotation@ => '$1',
                                                                                                        privilegeAnnotationList@ => '$2'}}.
     functionAnnotation -> privilegeAnnotationList                          : #{functionAnnotation => #{privilegeAnnotationList@ => '$1'}}.
```

- **functionLegacyAnnotation**

```
New: n/a
 
Old: functionLegacyAnnotation -> '--<>' LEGACY_NAME_FUNCTION '=' NAME : #{functionLegacyAnnotation => #{type@ => unwrap_2_list('$2'),
                                                                                                        value@ => unwrap_2_list('$4')}}.
```

- **packageFunctionDeclaration**

```
New: packageFunctionDeclaration ->                                        functionHeading                                         ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1'}}.
     packageFunctionDeclaration ->                                        functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1',
                                                                                                                                                                           packageFunctionDeclarationAttributeList@ => '$2'}}.
     packageFunctionDeclaration ->                     functionAnnotation functionHeading                                         ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                                           functionHeading@ => '$2'}}.
     packageFunctionDeclaration ->                     functionAnnotation functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                                           functionHeading@ => '$2',
                                                                                                                                                                           packageFunctionDeclarationAttributeList@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation                    functionHeading                                         ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                           functionHeading@ => '$2'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation                    functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                           functionHeading@ => '$2',
                                                                                                                                                                           packageFunctionDeclarationAttributeList@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation functionAnnotation functionHeading                                         ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                           functionAnnotation@ => '$2',
                                                                                                                                                                           functionHeading@ => '$3'}}.
     packageFunctionDeclaration -> apiHiddenAnnotation functionAnnotation functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                                           functionAnnotation@ => '$2',
                                                                                                                                                                           functionHeading@ => '$3',
                                                                                                                                                                           packageFunctionDeclarationAttributeList@ => '$4'}}.
 
Old: packageFunctionDeclaration ->                    functionHeading                                         ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1'}}.
     packageFunctionDeclaration ->                    functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{functionHeading@ => '$1',
                                                                                                                                                       packageFunctionDeclarationAttributeList@ => '$2'}}.
     packageFunctionDeclaration -> functionAnnotation functionHeading                                         ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                       functionHeading@ => '$2'}}.
     packageFunctionDeclaration -> functionAnnotation functionHeading packageFunctionDeclarationAttributeList ';' : #{packageFunctionDeclaration  => #{functionAnnotation@ => '$1',
                                                                                                                                                       functionHeading@ => '$2',
                                                                                                                                                       packageFunctionDeclarationAttributeList@ => '$3'}}.
```

- **packageItem**

```
New: packageItem -> packageFunctionDeclaration           : #{packageItem  => #{packageFunctionDeclaration@ => '$1'}}.
     packageItem -> packageFunctionDeclaration  MAN_PAGE : #{packageItem  => #{man_page@ => unwrap_2_list('$2'),
                                                                               packageFunctionDeclaration@ => '$1'}}.
     packageItem -> packageProcedureDeclaration          : #{packageItem  => #{packageProcedureDeclaration@ => '$1'}}.
     packageItem -> packageProcedureDeclaration MAN_PAGE : #{packageItem  => #{man_page@ => unwrap_2_list('$2'),
                                                                               packageProcedureDeclaration@ => '$1'}}.
 
Old: packageItem -> packageFunctionDeclaration  : '$1'.
     packageItem -> packageProcedureDeclaration : '$1'.
```

- **packageItemList**

```
New: packageItemList -> packageItemSimple                      : ['$1'].
     packageItemList -> packageItemConditional                 : ['$1'].
     packageItemList -> packageItemSimple      packageItemList : ['$1' | '$2'].
     packageItemList -> packageItemConditional packageItemList : ['$1' | '$2'].
 
Old: n/a
```

- **packageProcedureDeclaration**

```
New: packageProcedureDeclaration ->                                         procedureHeading                    ';' : #{packageProcedureDeclaration  => #{procedureHeading@ => '$1'}}.
     packageProcedureDeclaration ->                                         procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{procedureHeading@ => '$1',
                                                                                                                                                          accessibleByClause@ => '$2'}}.
     packageProcedureDeclaration ->                     procedureAnnotation procedureHeading                    ';' : #{packageProcedureDeclaration  => #{procedureAnnotation@ => '$1',
                                                                                                                                                          procedureHeading@ => '$2'}}.
     packageProcedureDeclaration ->                     procedureAnnotation procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{procedureAnnotation@ => '$1',
                                                                                                                                                          procedureHeading@ => '$2',
                                                                                                                                                          accessibleByClause@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation                     procedureHeading                    ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                          procedureHeading@ => '$2'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation                     procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                          procedureHeading@ => '$2',
                                                                                                                                                          accessibleByClause@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation procedureAnnotation procedureHeading                    ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                          procedureAnnotation@ => '$2',
                                                                                                                                                          procedureHeading@ => '$3'}}.
     packageProcedureDeclaration -> apiHiddenAnnotation procedureAnnotation procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{apiHiddenAnnotation@ => '$1',
                                                                                                                                                          procedureAnnotation@ => '$2',
                                                                                                                                                          procedureHeading@ => '$3',
                                                                                                                                                          accessibleByClause@ => '$4'}}.
 
Old: packageProcedureDeclaration ->                     procedureHeading                    ';' : #{packageProcedureDeclaration  => #{procedureHeading@ => '$1'}}.
     packageProcedureDeclaration ->                     procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{procedureHeading@ => '$1',
                                                                                                                                      accessibleByClause@ => '$2'}}.
     packageProcedureDeclaration -> procedureAnnotation procedureHeading                    ';' : #{packageProcedureDeclaration  => #{procedureAnnotation@ => '$1',
                                                                                                                                      procedureHeading@ => '$2'}}.
     packageProcedureDeclaration -> procedureAnnotation procedureHeading accessibleByClause ';' : #{packageProcedureDeclaration  => #{procedureAnnotation@ => '$1',
                                                                                                                                      procedureHeading@ => '$2',
                                                                                                                                      accessibleByClause@ => '$3'}}.
```

- **parameterAnnotation**

```
New: n/a
 
Old: parameterAnnotation -> '--<>' LOGGER_TO_CHARACTER '=' FALSE : #{parameterAnnotation => #{type@ => unwrap_2_list('$2'),
```

- **parameterDeclarationCommaList**

```
New: parameterDeclarationCommaList -> parameterDeclaration                                   : ['$1'].
     parameterDeclarationCommaList -> parameterDeclaration ',' parameterDeclarationCommaList : ['$1' | '$3'].
 
Old: parameterDeclarationCommaList -> parameterDeclarationHelper                                   : ['$1'].
     parameterDeclarationCommaList -> parameterDeclarationHelper ',' parameterDeclarationCommaList : ['$1' | '$3'].
```

- **parameterDeclarationHelper**

```
New: n/a.
 
Old: parameterDeclarationHelper ->                     parameterDeclaration : #{parameterDeclarationHelper => #{parameterDeclaration@ => '$1'}}.
     parameterDeclarationHelper -> parameterAnnotation parameterDeclaration : #{parameterDeclarationHelper => #{parameterAnnotation@ => '$1',
                                                                                                                parameterDeclaration@ => '$2'}}.
```

- **plsqlPackageSource**

```
New: plsqlPackageSource ->          NAME                                               as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$2',
                                                                                                                                                           packageItemList@ => '$3',
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1')}}.
     plsqlPackageSource ->          NAME                                               as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$2',
                                                                                                                                                           packageItemList@ => '$3',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$5'),
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1')}}.
     plsqlPackageSource ->          NAME                                               as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$2',
                                                                                                                                                           man_page@ => unwrap_2_list('$3'),
                                                                                                                                                           packageItemList@ => '$4',
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1')}}.
     plsqlPackageSource ->          NAME                                               as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$2',
                                                                                                                                                           man_page@ => unwrap_2_list('$3'),
                                                                                                                                                           packageItemList@ => '$4',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$6'),
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1')}}.
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3',
                                                                                                                                                           packageItemList@ => '$4',
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$2'}}.
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3',
                                                                                                                                                           packageItemList@ => '$4',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$6'),
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$2'}}.
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3',
                                                                                                                                                           man_page@ => unwrap_2_list('$4'),
                                                                                                                                                           packageItemList@ => '$5',
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$2'}}.
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3',
                                                                                                                                                           man_page@ => unwrap_2_list('$4'),
                                                                                                                                                           packageItemList@ => '$5',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$7'),
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$2'}}.
     plsqlPackageSource ->          NAME sharingClause                                 as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3',
                                                                                                                                                           packageItemList@ => '$4',
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           sharingClause@ => '$2'}}.
     plsqlPackageSource ->          NAME sharingClause                                 as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3',
                                                                                                                                                           packageItemList@ => '$4',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$6'),
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           sharingClause@ => '$2'}}.
     plsqlPackageSource ->          NAME sharingClause                                 as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$3',
                                                                                                                                                           man_page@ => unwrap_2_list('$4'),
                                                                                                                                                           packageItemList@ => '$5',
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           sharingClause@ => '$2'}}.
     plsqlPackageSource ->          NAME sharingClause                                 as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$3',
                                                                                                                                                           man_page@ => unwrap_2_list('$4'),
                                                                                                                                                           packageItemList@ => '$5',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$7'),
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           sharingClause@ => '$2'}}.
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4',
                                                                                                                                                           packageItemList@ => '$5',
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$3',
                                                                                                                                                           sharingClause@ => '$2'}}.
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4',
                                                                                                                                                           packageItemList@ => '$5',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$7'),
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$3',
                                                                                                                                                           sharingClause@ => '$2'}}.
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4',
                                                                                                                                                           man_page@ => unwrap_2_list('$5'),
                                                                                                                                                           packageItemList@ => '$6',
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$3',
                                                                                                                                                           sharingClause@ => '$2'}}.
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4',
                                                                                                                                                           man_page@ => unwrap_2_list('$5'),
                                                                                                                                                           packageItemList@ => '$6',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$8'),
                                                                                                                                                           packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$3',
                                                                                                                                                           sharingClause@ => '$2'}}.
     plsqlPackageSource -> NAME '.' NAME                                               as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4',
                                                                                                                                                           packageItemList@ => '$5',
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')])}}.
     plsqlPackageSource -> NAME '.' NAME                                               as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4',
                                                                                                                                                           packageItemList@ => '$5',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$7'),
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')])}}.
     plsqlPackageSource -> NAME '.' NAME                                               as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$4',
                                                                                                                                                           man_page@ => unwrap_2_list('$5'),
                                                                                                                                                           packageItemList@ => '$6',
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')])}}.
     plsqlPackageSource -> NAME '.' NAME                                               as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$4',
                                                                                                                                                           man_page@ => unwrap_2_list('$5'),
                                                                                                                                                           packageItemList@ => '$6',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$8'),
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')])}}.
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5',
                                                                                                                                                           packageItemList@ => '$6',
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5',
                                                                                                                                                           packageItemList@ => '$6',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$8'),
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5',
                                                                                                                                                           man_page@ => unwrap_2_list('$6'),
                                                                                                                                                           packageItemList@ => '$7',
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5',
                                                                                                                                                           man_page@ => unwrap_2_list('$6'),
                                                                                                                                                           packageItemList@ => '$7',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$9'),
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5',
                                                                                                                                                           packageItemList@ => '$6',
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           sharingClause@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5',
                                                                                                                                                           packageItemList@ => '$6',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$8'),
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           sharingClause@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$5',
                                                                                                                                                           man_page@ => unwrap_2_list('$6'),
                                                                                                                                                           packageItemList@ => '$7',
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           sharingClause@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$5',
                                                                                                                                                           man_page@ => unwrap_2_list('$6'),
                                                                                                                                                           packageItemList@ => '$7',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$9'),
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           sharingClause@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$6',
                                                                                                                                                           packageItemList@ => '$7',
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$5',
                                                                                                                                                           sharingClause@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is          packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$6',
                                                                                                                                                           packageItemList@ => '$7',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$9'),
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$5',
                                                                                                                                                           sharingClause@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END      : #{plsqlPackageSource => #{asIs@ => '$6',
                                                                                                                                                           man_page@ => unwrap_2_list('$7'),
                                                                                                                                                           packageItemList@ => '$8',
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$5',
                                                                                                                                                           sharingClause@ => '$4'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList as_is MAN_PAGE packageItemList END NAME : #{plsqlPackageSource => #{asIs@ => '$6',
                                                                                                                                                           man_page@ => unwrap_2_list('$7'),
                                                                                                                                                           packageItemList@ => '$8',
                                                                                                                                                           packageNameEnd@ => unwrap_2_list('$10'),
                                                                                                                                                           packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                                           plsqlPackageSourceAttributeList@ => '$5',
                                                                                                                                                           sharingClause@ => '$4'}}.
 
Old: plsqlPackageSource ->          NAME                                               AS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               asIs@ => unwrap_2_list('$2'),
                                                                                                                                               packageItemList@ => '$3'}}.
     plsqlPackageSource ->          NAME                                               IS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               asIs@ => unwrap_2_list('$2'),
                                                                                                                                               packageItemList@ => '$3'}}.
     plsqlPackageSource ->          NAME                                               AS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               asIs@ => unwrap_2_list('$2'),
                                                                                                                                               packageItemList@ => '$3',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$5')}}.
     plsqlPackageSource ->          NAME                                               IS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               asIs@ => unwrap_2_list('$2'),
                                                                                                                                               packageItemList@ => '$3',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$5')}}.
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList AS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$2',
                                                                                                                                               asIs@ => unwrap_2_list('$3'),
                                                                                                                                               packageItemList@ => '$4'}}.
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList IS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$2',
                                                                                                                                               asIs@ => unwrap_2_list('$3'),
                                                                                                                                               packageItemList@ => '$4'}}.
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList AS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$2',
                                                                                                                                               asIs@ => unwrap_2_list('$3'),
                                                                                                                                               packageItemList@ => '$4',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$6')}}.
     plsqlPackageSource ->          NAME               plsqlPackageSourceAttributeList IS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$2',
                                                                                                                                               asIs@ => unwrap_2_list('$3'),
                                                                                                                                               packageItemList@ => '$4',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$6')}}.
     plsqlPackageSource ->          NAME sharingClause                                 AS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               sharingClause@ => '$2',
                                                                                                                                               asIs@ => unwrap_2_list('$3'),
                                                                                                                                               packageItemList@ => '$4'}}.
     plsqlPackageSource ->          NAME sharingClause                                 IS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               sharingClause@ => '$2',
                                                                                                                                               asIs@ => unwrap_2_list('$3'),
                                                                                                                                               packageItemList@ => '$4'}}.
     plsqlPackageSource ->          NAME sharingClause                                 AS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               sharingClause@ => '$2',
                                                                                                                                               asIs@ => unwrap_2_list('$3'),
                                                                                                                                               packageItemList@ => '$4',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$6')}}.
     plsqlPackageSource ->          NAME sharingClause                                 IS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               sharingClause@ => '$2',
                                                                                                                                               asIs@ => unwrap_2_list('$3'),
                                                                                                                                               packageItemList@ => '$4',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$6')}}.
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList AS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               sharingClause@ => '$2',
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$3',
                                                                                                                                               asIs@ => unwrap_2_list('$4'),
                                                                                                                                               packageItemList@ => '$5'}}.
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList IS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               sharingClause@ => '$2',
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$3',
                                                                                                                                               asIs@ => unwrap_2_list('$4'),
                                                                                                                                               packageItemList@ => '$5'}}.
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList AS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               sharingClause@ => '$2',
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$3',
                                                                                                                                               asIs@ => unwrap_2_list('$4'),
                                                                                                                                               packageItemList@ => '$5',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$7')}}.
     plsqlPackageSource ->          NAME sharingClause plsqlPackageSourceAttributeList IS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => unwrap_2_list('$1'),
                                                                                                                                               sharingClause@ => '$2',
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$3',
                                                                                                                                               asIs@ => unwrap_2_list('$4'),
                                                                                                                                               packageItemList@ => '$5',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$7')}}.
     plsqlPackageSource -> NAME '.' NAME                                               AS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               asIs@ => unwrap_2_list('$4'),
                                                                                                                                               packageItemList@ => '$5'}}.
     plsqlPackageSource -> NAME '.' NAME                                               IS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               asIs@ => unwrap_2_list('$4'),
                                                                                                                                               packageItemList@ => '$5'}}.
     plsqlPackageSource -> NAME '.' NAME                                               AS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               asIs@ => unwrap_2_list('$4'),
                                                                                                                                               packageItemList@ => '$5',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$7')}}.
     plsqlPackageSource -> NAME '.' NAME                                               IS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               asIs@ => unwrap_2_list('$4'),
                                                                                                                                               packageItemList@ => '$5',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$7')}}.
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList AS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$4',
                                                                                                                                               asIs@ => unwrap_2_list('$5'),
                                                                                                                                               packageItemList@ => '$6'}}.
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList IS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$4',
                                                                                                                                               asIs@ => unwrap_2_list('$5'),
                                                                                                                                               packageItemList@ => '$6'}}.
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList AS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$4',
                                                                                                                                               asIs@ => unwrap_2_list('$5'),
                                                                                                                                               packageItemList@ => '$6',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$8')}}.
     plsqlPackageSource -> NAME '.' NAME               plsqlPackageSourceAttributeList IS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$4',
                                                                                                                                               asIs@ => unwrap_2_list('$5'),
                                                                                                                                               packageItemList@ => '$6',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$8')}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 AS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               sharingClause@ => '$4',
                                                                                                                                               asIs@ => unwrap_2_list('$5'),
                                                                                                                                               packageItemList@ => '$6'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 IS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               sharingClause@ => '$4',
                                                                                                                                               asIs@ => unwrap_2_list('$5'),
                                                                                                                                               packageItemList@ => '$6'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 AS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               sharingClause@ => '$4',
                                                                                                                                               asIs@ => unwrap_2_list('$5'),
                                                                                                                                               packageItemList@ => '$6',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$8')}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause                                 IS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               sharingClause@ => '$4',
                                                                                                                                               asIs@ => unwrap_2_list('$5'),
                                                                                                                                               packageItemList@ => '$6',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$8')}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList AS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               sharingClause@ => '$4',
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$5',
                                                                                                                                               asIs@ => unwrap_2_list('$6'),
                                                                                                                                               packageItemList@ => '$7'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList IS packageItemList END      : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               sharingClause@ => '$4',
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$5',
                                                                                                                                               asIs@ => unwrap_2_list('$6'),
                                                                                                                                               packageItemList@ => '$7'}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList AS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               sharingClause@ => '$4',
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$5',
                                                                                                                                               asIs@ => unwrap_2_list('$6'),
                                                                                                                                               packageItemList@ => '$7',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$9')}}.
     plsqlPackageSource -> NAME '.' NAME sharingClause plsqlPackageSourceAttributeList IS packageItemList END NAME : #{plsqlPackageSource => #{packageNameStart@ => lists:append([unwrap_2_list('$1'), ".", unwrap_2_list('$3')]),
                                                                                                                                               sharingClause@ => '$4',
                                                                                                                                               plsqlPackageSourceAttributeList@ => '$5',
                                                                                                                                               asIs@ => unwrap_2_list('$6'),
                                                                                                                                               packageItemList@ => '$7',
                                                                                                                                               packageNameEnd@ => unwrap_2_list('$9')}}.
```

- **privilegeAnnotationList**

```
New: privilegeAnnotationList -> apiGroupAnnotation                                : ['$1'].
     privilegeAnnotationList -> apiGroupAnnotation        privilegeAnnotationList : ['$1' | '$2'].
     privilegeAnnotationList -> objectPrivilegeAnnotation                         : ['$1'].
     privilegeAnnotationList -> objectPrivilegeAnnotation privilegeAnnotationList : ['$1' | '$2'].
     privilegeAnnotationList -> systemPrivilegeAnnotation                         : ['$1'].
     privilegeAnnotationList -> systemPrivilegeAnnotation privilegeAnnotationList : ['$1' | '$2'].
 
Old: n/a
```

- **privilegeRoleAnnotationList**

```
New: n/a
 
Old: privilegeRoleAnnotationList -> objectPrivilegeAnnotation                             : ['$1'].
     privilegeRoleAnnotationList -> objectPrivilegeAnnotation privilegeRoleAnnotationList : ['$1' | '$2'].
     privilegeRoleAnnotationList -> roleAnnotation                                        : ['$1'].
     privilegeRoleAnnotationList -> roleAnnotation            privilegeRoleAnnotationList : ['$1' | '$2'].
     privilegeRoleAnnotationList -> systemPrivilegeAnnotation                             : ['$1'].
     privilegeRoleAnnotationList -> systemPrivilegeAnnotation privilegeRoleAnnotationList : ['$1' | '$2'].
```

- **procedureAnnotation**

```
New: procedureAnnotation -> privilegeAnnotationList : #{procedureAnnotation => #{privilegeAnnotationList@ => '$1'}}.
 
Old: procedureAnnotation -> functionLegacyAnnotation  procedureLegacyAnnotation privilegeAnnotationList : #{procedureAnnotation => #{functionLegacyAnnotation@ => '$1',
                                                                                                                                     procedureLegacyAnnotation@ => '$2',
                                                                                                                                     privilegeAnnotationList@ => '$3'}}.
     procedureAnnotation -> functionLegacyAnnotation  procedureLegacyAnnotation                         : #{procedureAnnotation => #{functionLegacyAnnotation@ => '$1',
                                                                                                                                     procedureLegacyAnnotation@ => '$2'}}.
     procedureAnnotation -> functionLegacyAnnotation  privilegeAnnotationList                           : #{procedureAnnotation => #{functionLegacyAnnotation@ => '$1',
                                                                                                                                     privilegeAnnotationList@ => '$2'}}.
     procedureAnnotation -> procedureLegacyAnnotation privilegeAnnotationList                           : #{procedureAnnotation => #{procedureLegacyAnnotation@ => '$1',
                                                                                                                                     privilegeAnnotationList@ => '$2'}}.
     procedureAnnotation -> functionLegacyAnnotation                                                    : #{procedureAnnotation => #{functionLegacyAnnotation@ => '$1'}}.
     procedureAnnotation -> procedureLegacyAnnotation                                                   : #{procedureAnnotation => #{procedureLegacyAnnotation@ => '$1'}}.
     procedureAnnotation -> privilegeAnnotationList                                                     : #{procedureAnnotation => #{privilegeAnnotationList@ => '$1'}}.
```

- **procedureLegacyAnnotation**

```
New: n/a
 
Old: procedureLegacyAnnotation -> '--<>' LEGACY_NAME_PROCEDURE '=' NAME : #{procedureLegacyAnnotation => #{type@ => unwrap_2_list('$2'),
                                                                                                           value@ => unwrap_2_list('$4')}}.
```

- **roleAnnotation**

```
New: roleAnnotation -> '--<>' ROLE '=' NAME : #{roleAnnotation => #{type@ => unwrap_2_list('$2'),
                                                                    role@ => '$2'}}.
 
Old: n/a
```

- **roleAnnotation**

```
New: systemPrivilegeType -> ALTER DATABASE         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> ALTER SESSION          : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> ALTER USER             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE ANY CONTEXT     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE ANY CREDENTIAL  : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE ANY DIRECTORY   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE CREDENTIAL      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE EXTERNAL JOB    : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE JOB             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE PROCEDURE       : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE SEQUENCE        : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE SESSION         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TABLE           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TRIGGER         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TYPE            : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE VIEW            : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> DROP ANY DIRECTORY     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> FLASHBACK ANY TABLE    : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> INHERIT ANY PRIVILEGES : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SELECT ANY DIRECTORY   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SELECT ANY TABLE       : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SET CONTAINER          : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> SYSDBA                 : unwrap_2_list('$1').
     systemPrivilegeType -> UNLIMITED TABLESPACE   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
 
Old: systemPrivilegeType -> ALTER DATABASE         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> ALTER SESSION          : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE ANY CONTEXT     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE ANY CREDENTIAL  : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE ANY DIRECTORY   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE CREDENTIAL      : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE EXTERNAL JOB    : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> CREATE JOB             : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE PROCEDURE       : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE SEQUENCE        : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE SESSION         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TABLE           : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TRIGGER         : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE TYPE            : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> CREATE VIEW            : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> DROP ANY DIRECTORY     : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> FLASHBACK ANY TABLE    : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> INHERIT ANY PRIVILEGES : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SELECT ANY DIRECTORY   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SELECT ANY TABLE       : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2'), " ", unwrap_2_list('$3')]).
     systemPrivilegeType -> SET CONTAINER          : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
     systemPrivilegeType -> SYSDBA                 : unwrap_2_list('$1').
     systemPrivilegeType -> UNLIMITED TABLESPACE   : lists:append([unwrap_2_list('$1'), " ", unwrap_2_list('$2')]).
```

----------

## Version 1.0.0

Release Date: 28.07.2018


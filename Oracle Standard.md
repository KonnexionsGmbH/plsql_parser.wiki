## Worth mentioning deviations from the Oracle PL/SQL Standard (Version 18c):

### 1 Covered Language Range

- **Statement: `CREATE PACKAGE`**

### 2 Restrictions

#### 2.1 Conditional Compilation

Conditional compilation is only allowed on the `packageItem` level.

```
plsqlPackageSource ::= ( NAME '.' )? NAME sharingClause? plsqlPackageSourceAttribute*
                                     ( 'IS' | 'AS' ) ( packageItem | packageItemConditional )+ 'END' ( NAME )?

packageItemConditional ::= ( ( '$IF' | '$ELSIF' ) expression '$THEN' packageItem '$END'? )
                         | ( '$ELSE' packageItem  '$END' )
```


#### 2.2 Single Line Comments

In order to distinguish single line comments from annotations, a space must follow the double hyphen (--) in a single line comment.

### 3 Extensions

#### 3.1 Method Annotations in Implementation Packages

The **api group annotation** can be used to manage access rights for an entire group of public methods.

```
apiGroupAnnotation ::= '--<>' 'API_GROUP' '=' NAME
```

The **api hidden annotation** allows you to declare a method private.

```
apiHiddenAnnotation ::= '--<>' 'API_HIDDEN' '=' 'TRUE'
```

**Object privilege annotations** can be used to define the object privileges necessary to execute the wrapper function.

```
objectPrivilegeAnnotation -> '--<>' OBJECT_PRIVILEGE objectPrivilegeType '=' NAME
objectPrivilegeAnnotation -> '--<>' OBJECT_PRIVILEGE objectPrivilegeType '=' NAME '.' NAME

objectPrivilegeType -> ALTER
objectPrivilegeType -> DEBUG
objectPrivilegeType -> DELETE
objectPrivilegeType -> EXECUTE
objectPrivilegeType -> FLASHBACK ARCHIVE
objectPrivilegeType -> INDEX
objectPrivilegeType -> INHERIT PRIVILEGES
objectPrivilegeType -> INHERIT REMOTE PRIVILEGES
objectPrivilegeType -> INSERT
objectPrivilegeType -> KEEP SEQUENCE
objectPrivilegeType -> MERGE VIEW
objectPrivilegeType -> ON COMMIT REFRESH
objectPrivilegeType -> QUERY REWRITE
objectPrivilegeType -> READ
objectPrivilegeType -> REFERENCES
objectPrivilegeType -> SELECT
objectPrivilegeType -> TRANSLATE SQL 
objectPrivilegeType -> UNDER
objectPrivilegeType -> UPDATE
objectPrivilegeType -> USE
objectPrivilegeType -> WRITE
```

**System privilege annotations** can be used to define the system privileges necessary to execute the wrapper function.

```
systemPrivilegeAnnotation -> '--<>' SYSTEM_PRIVILEGE '=' systemPrivilegeType

systemPrivilegeType -> ALTER DATABASE
systemPrivilegeType -> ALTER SESSION
systemPrivilegeType -> ALTER USER
systemPrivilegeType -> CREATE ANY CONTEXT
systemPrivilegeType -> CREATE ANY CREDENTIAL
systemPrivilegeType -> CREATE ANY DIRECTORY
systemPrivilegeType -> CREATE CREDENTIAL
systemPrivilegeType -> CREATE EXTERNAL JOB
systemPrivilegeType -> CREATE JOB
systemPrivilegeType -> CREATE PROCEDURE
systemPrivilegeType -> CREATE SEQUENCE
systemPrivilegeType -> CREATE SESSION
systemPrivilegeType -> CREATE TABLE
systemPrivilegeType -> CREATE TRIGGER
systemPrivilegeType -> CREATE TYPE
systemPrivilegeType -> CREATE VIEW
systemPrivilegeType -> DROP ANY DIRECTORY
systemPrivilegeType -> FLASHBACK ANY TABLE
systemPrivilegeType -> INHERIT ANY PRIVILEGES
systemPrivilegeType -> SELECT ANY DIRECTORY
systemPrivilegeType -> SELECT ANY TABLE
systemPrivilegeType -> SET CONTAINER
systemPrivilegeType -> SYSDBA
systemPrivilegeType -> UNLIMITED TABLESPACE
```

#### 3.2 Mandatory Order of Annotations:

1. apiHiddenAnnotation
2. apiGroupAnnotations or privilegeAnnotations (in any order)


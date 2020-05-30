## plsqlScript: ##

![](diagram/plsqlScript.png)

no references

  

## plsqlUnit: ##

![](diagram/plsqlUnit.png)

referenced by:

  - [plsqlScript](#plsqlScript "plsqlScript")

  

## createPackage: ##

![](diagram/createPackage.png)

referenced by:

  - [plsqlUnit](#plsqlUnit "plsqlUnit")

  

## sqlplusCommand: ##

![](diagram/sqlplusCommand.png)

referenced by:

  - [plsqlUnit](#plsqlUnit "plsqlUnit")

  

## plsqlPackageSource: ##

![](diagram/plsqlPackageSource.png)

referenced by:

  - [createPackage](#createPackage "createPackage")

  

## privilegeRoleAnnotationList: ##

![](diagram/privilegeRoleAnnotationList.png)

referenced by:

  - [functionAnnotation](#functionAnnotation "functionAnnotation")
  - [procedureAnnotation](#procedureAnnotation "procedureAnnotation")

  

## apiGroupAnnotation: ##

![](diagram/apiGroupAnnotation.png)

referenced by:

  - [privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")

  

## as\_is: ##

![](diagram/as_is.png)

no references

  

## objectPrivilegeAnnotation: ##

![](diagram/objectPrivilegeAnnotation.png)

referenced by:

  - [privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")

  

## systemPrivilegeAnnotation: ##

![](diagram/systemPrivilegeAnnotation.png)

referenced by:

  - [privilegeRoleAnnotationList](#privilegeRoleAnnotationList "privilegeRoleAnnotationList")

  

## objectPrivilegeType: ##

![](diagram/objectPrivilegeType.png)

referenced by:

  - [objectPrivilegeAnnotation](#objectPrivilegeAnnotation "objectPrivilegeAnnotation")

  

## packageItem: ##

![](diagram/packageItem.png)

referenced by:

  - [packageItemConditional](#packageItemConditional "packageItemConditional")
  - [packageItemSimple](#packageItemSimple "packageItemSimple")

  

## sharingClause: ##

![](diagram/sharingClause.png)

referenced by:

  - [plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")

  

## systemPrivilegeType: ##

![](diagram/systemPrivilegeType.png)

referenced by:

  - [systemPrivilegeAnnotation](#systemPrivilegeAnnotation "systemPrivilegeAnnotation")

  

## accessibleByClause: ##

![](diagram/accessibleByClause.png)

referenced by:

  - [packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")
  - [packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")
  - [plsqlPackageSourceAttribute](#plsqlPackageSourceAttribute "plsqlPackageSourceAttribute")

  

## defaultCollationClause: ##

![](diagram/defaultCollationClause.png)

referenced by:

  - [plsqlPackageSourceAttribute](#plsqlPackageSourceAttribute "plsqlPackageSourceAttribute")

  

## invokerRightsClause: ##

![](diagram/invokerRightsClause.png)

referenced by:

  - [plsqlPackageSourceAttribute](#plsqlPackageSourceAttribute "plsqlPackageSourceAttribute")

  

## itemDeclaration: ##

![](diagram/itemDeclaration.png)

referenced by:

  - [packageItem](#packageItem "packageItem")

  

## packageFunctionDeclaration: ##

![](diagram/packageFunctionDeclaration.png)

referenced by:

  - [packageItem](#packageItem "packageItem")

  

## packageItemConditional: ##

![](diagram/packageItemConditional.png)

referenced by:

  - [plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")

  

## packageItemSimple: ##

![](diagram/packageItemSimple.png)

referenced by:

  - [plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")

  

## plsqlPackageSourceAttribute: ##

![](diagram/plsqlPackageSourceAttribute.png)

referenced by:

  - [plsqlPackageSource](#plsqlPackageSource "plsqlPackageSource")

  

## packageProcedureDeclaration: ##

![](diagram/packageProcedureDeclaration.png)

referenced by:

  - [packageItem](#packageItem "packageItem")

  

## typeDefinition: ##

![](diagram/typeDefinition.png)

referenced by:

  - [packageItem](#packageItem "packageItem")

  

## collectionTypeDefinition: ##

![](diagram/collectionTypeDefinition.png)

referenced by:

  - [typeDefinition](#typeDefinition "typeDefinition")

  

## constantDeclaration: ##

![](diagram/constantDeclaration.png)

referenced by:

  - [itemDeclaration](#itemDeclaration "itemDeclaration")

  

## exceptionDeclaration: ##

![](diagram/exceptionDeclaration.png)

referenced by:

  - [itemDeclaration](#itemDeclaration "itemDeclaration")

  

## functionAnnotation: ##

![](diagram/functionAnnotation.png)

referenced by:

  - [packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")

  

## functionHeading: ##

![](diagram/functionHeading.png)

referenced by:

  - [packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")

  

## pragmaDeclaration: ##

![](diagram/pragmaDeclaration.png)

referenced by:

  - [itemDeclaration](#itemDeclaration "itemDeclaration")

  

## procedureAnnotation: ##

![](diagram/procedureAnnotation.png)

referenced by:

  - [packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")

  

## procedureHeading: ##

![](diagram/procedureHeading.png)

referenced by:

  - [packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")

  

## recordTypeDefinition: ##

![](diagram/recordTypeDefinition.png)

referenced by:

  - [typeDefinition](#typeDefinition "typeDefinition")

  

## refCursorTypeDefinition: ##

![](diagram/refCursorTypeDefinition.png)

referenced by:

  - [typeDefinition](#typeDefinition "typeDefinition")

  

## subtypeDefinition: ##

![](diagram/subtypeDefinition.png)

referenced by:

  - [typeDefinition](#typeDefinition "typeDefinition")

  

## variableDeclaration: ##

![](diagram/variableDeclaration.png)

referenced by:

  - [itemDeclaration](#itemDeclaration "itemDeclaration")

  

## accessor: ##

![](diagram/accessor.png)

referenced by:

  - [accessibleByClause](#accessibleByClause "accessibleByClause")

  

## apiHiddenAnnotation: ##

![](diagram/apiHiddenAnnotation.png)

referenced by:

  - [packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")
  - [packageProcedureDeclaration](#packageProcedureDeclaration "packageProcedureDeclaration")

  

## assocArrayTypeDef: ##

![](diagram/assocArrayTypeDef.png)

referenced by:

  - [collectionTypeDefinition](#collectionTypeDefinition "collectionTypeDefinition")

  

## dataType\_1: ##

![](diagram/dataType_1.png)

referenced by:

  - [assocArrayTypeDef](#assocArrayTypeDef "assocArrayTypeDef")
  - [constantDeclaration](#constantDeclaration "constantDeclaration")
  - [fieldDefinition](#fieldDefinition "fieldDefinition")
  - [functionHeading](#functionHeading "functionHeading")
  - [parameterDeclaration](#parameterDeclaration "parameterDeclaration")
  - [subtypeDefinition](#subtypeDefinition "subtypeDefinition")
  - [variableDeclaration](#variableDeclaration "variableDeclaration")
  - [varrayTypeDef](#varrayTypeDef "varrayTypeDef")

  

## dataType\_2: ##

![](diagram/dataType_2.png)

referenced by:

  - [assocArrayTypeDef](#assocArrayTypeDef "assocArrayTypeDef")
  - [constantDeclaration](#constantDeclaration "constantDeclaration")
  - [fieldDefinition](#fieldDefinition "fieldDefinition")
  - [functionHeading](#functionHeading "functionHeading")
  - [parameterDeclaration](#parameterDeclaration "parameterDeclaration")
  - [subtypeDefinition](#subtypeDefinition "subtypeDefinition")
  - [variableDeclaration](#variableDeclaration "variableDeclaration")
  - [varrayTypeDef](#varrayTypeDef "varrayTypeDef")

  

## fieldDefinition: ##

![](diagram/fieldDefinition.png)

referenced by:

  - [recordTypeDefinition](#recordTypeDefinition "recordTypeDefinition")

  

## packageFunctionDeclarationAttribute: ##

![](diagram/packageFunctionDeclarationAttribute.png)

referenced by:

  - [packageFunctionDeclaration](#packageFunctionDeclaration "packageFunctionDeclaration")

  

## pragmaParameterExceptionInit: ##

![](diagram/pragmaParameterExceptionInit.png)

referenced by:

  - [pragmaDeclaration](#pragmaDeclaration "pragmaDeclaration")

  

## pragmaParameterRestrictReferences: ##

![](diagram/pragmaParameterRestrictReferences.png)

referenced by:

  - [pragmaDeclaration](#pragmaDeclaration "pragmaDeclaration")

  

## varrayTypeDef: ##

![](diagram/varrayTypeDef.png)

referenced by:

  - [collectionTypeDefinition](#collectionTypeDefinition "collectionTypeDefinition")

  

## nameExtended: ##

![](diagram/nameExtended.png)

referenced by:

  - [fieldDefinition](#fieldDefinition "fieldDefinition")
  - [functionHeading](#functionHeading "functionHeading")

  

## parameterDeclaration: ##

![](diagram/parameterDeclaration.png)

referenced by:

  - [functionHeading](#functionHeading "functionHeading")
  - [procedureHeading](#procedureHeading "procedureHeading")

  

## restrictReferencesList: ##

![](diagram/restrictReferencesList.png)

referenced by:

  - [pragmaParameterRestrictReferences](#pragmaParameterRestrictReferences "pragmaParameterRestrictReferences")

  

## unitKind: ##

![](diagram/unitKind.png)

referenced by:

  - [accessor](#accessor "accessor")

  

## default: ##

![](diagram/default.png)

referenced by:

  - [constantDeclaration](#constantDeclaration "constantDeclaration")
  - [fieldDefinition](#fieldDefinition "fieldDefinition")
  - [parameterDeclaration](#parameterDeclaration "parameterDeclaration")
  - [variableDeclaration](#variableDeclaration "variableDeclaration")

  

## expression: ##

![](diagram/expression.png)

referenced by:

  - [default](#default "default")
  - [expression](#expression "expression")
  - [functionArg](#functionArg "functionArg")
  - [packageItemConditional](#packageItemConditional "packageItemConditional")
  - [streamingClause](#streamingClause "streamingClause")

  

## parallelEnabledClause: ##

![](diagram/parallelEnabledClause.png)

referenced by:

  - [packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")

  

## pipelinedClause: ##

![](diagram/pipelinedClause.png)

referenced by:

  - [packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")

  

## resultCacheClause: ##

![](diagram/resultCacheClause.png)

referenced by:

  - [packageFunctionDeclarationAttribute](#packageFunctionDeclarationAttribute "packageFunctionDeclarationAttribute")

  

## columnRef: ##

![](diagram/columnRef.png)

referenced by:

  - [expression](#expression "expression")
  - [parallelEnabledClause](#parallelEnabledClause "parallelEnabledClause")
  - [streamingClause](#streamingClause "streamingClause")

  

## streamingClause: ##

![](diagram/streamingClause.png)

referenced by:

  - [parallelEnabledClause](#parallelEnabledClause "parallelEnabledClause")

  

## dataSource: ##

![](diagram/dataSource.png)

referenced by:

  - [resultCacheClause](#resultCacheClause "resultCacheClause")

  

## functionRef: ##

![](diagram/functionRef.png)

referenced by:

  - [expression](#expression "expression")

  

## literal: ##

![](diagram/literal.png)

referenced by:

  - [expression](#expression "expression")

  

## parameterRef: ##

![](diagram/parameterRef.png)

referenced by:

  - [expression](#expression "expression")

  

## unaryAddOrSubtract: ##

![](diagram/unaryAddOrSubtract.png)

referenced by:

  - [expression](#expression "expression")

  

## functionArg: ##

![](diagram/functionArg.png)

referenced by:

  - [functionRef](#functionRef "functionRef")

  

## COMPARISON: ##

![](diagram/COMPARISON.png)

referenced by:

  - [expression](#expression "expression")

  


***
... generated by [Railroad Diagram Generator](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui") | [![](diagram/rr-1.59.1797.png)](https://www.bottlecaps.de/rr/ui "https://www.bottlecaps.de/rr/ui") |

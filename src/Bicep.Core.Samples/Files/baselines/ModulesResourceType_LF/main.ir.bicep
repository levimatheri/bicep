param deployConditional bool
//@[00:1418) ProgramExpression
//@[00:0028) ├─DeclaredParameterExpression { Name = deployConditional }
//@[24:0028) | └─AmbientTypeReferenceExpression { Name = bool }
//@[00:0000) |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |         ├─StringLiteralExpression { Value = generatedName-{0} } [UNPARENTED]
//@[00:0000) |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) |           ├─StringLiteralExpression { Value = generatedName } [UNPARENTED]
//@[00:0000) |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) | | └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) | |   ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) | |   └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) | |     ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) | |     ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) | |     | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) | |     | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) | |     |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) | |     |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) | |     |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) | |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) | |       ├─StringLiteralExpression { Value = nested-{0} } [UNPARENTED]
//@[00:0000) | |       └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) | |         ├─StringLiteralExpression { Value = nested } [UNPARENTED]
//@[00:0000) | |         └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) | |           └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) | └─ResourceDependencyExpression [UNPARENTED]
//@[00:0000) |   └─ModuleReferenceExpression [UNPARENTED]
//@[00:0000) | |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) | |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) | |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) | |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) | |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) | |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) | |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) | |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) | |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) | |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) | |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) | |         ├─StringLiteralExpression { Value = conditional-{0} } [UNPARENTED]
//@[00:0000) | |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) | |           ├─StringLiteralExpression { Value = conditional } [UNPARENTED]
//@[00:0000) | |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) | |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) | └─ResourceDependencyExpression [UNPARENTED]
//@[00:0000) |   └─ModuleReferenceExpression [UNPARENTED]
//@[00:0000) | |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) | |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) | |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) | |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) | |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) | |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) | |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) | |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) | |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) | |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) | |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) | |         ├─StringLiteralExpression { Value = loop-{0}-{1} } [UNPARENTED]
//@[00:0000) | |         ├─CopyIndexExpression [UNPARENTED]
//@[00:0000) | |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) | |           ├─StringLiteralExpression { Value = loop } [UNPARENTED]
//@[00:0000) | |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) | |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |         ├─StringLiteralExpression { Value = otherResourceGroup-{0} } [UNPARENTED]
//@[00:0000) |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) |           ├─StringLiteralExpression { Value = otherResourceGroup } [UNPARENTED]
//@[00:0000) |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |         ├─StringLiteralExpression { Value = otherSubscriptionResourceGroup-{0} } [UNPARENTED]
//@[00:0000) |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) |           ├─StringLiteralExpression { Value = otherSubscriptionResourceGroup } [UNPARENTED]
//@[00:0000) |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |         ├─StringLiteralExpression { Value = subscriptionScope-{0} } [UNPARENTED]
//@[00:0000) |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) |           ├─StringLiteralExpression { Value = subscriptionScope } [UNPARENTED]
//@[00:0000) |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |         ├─StringLiteralExpression { Value = tenantScope-{0} } [UNPARENTED]
//@[00:0000) |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) |           ├─StringLiteralExpression { Value = tenantScope } [UNPARENTED]
//@[00:0000) |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |         ├─StringLiteralExpression { Value = publishedWithFeatureDisabled-{0} } [UNPARENTED]
//@[00:0000) |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) |           ├─StringLiteralExpression { Value = publishedWithFeatureDisabled } [UNPARENTED]
//@[00:0000) |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |   └─ObjectPropertyExpression [UNPARENTED]
//@[00:0000) |     ├─StringLiteralExpression { Value = name } [UNPARENTED]
//@[00:0000) |     └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |       ├─StringLiteralExpression { Value = {0}/{1} } [UNPARENTED]
//@[00:0000) |       ├─ArrayAccessExpression [UNPARENTED]
//@[00:0000) |       | ├─IntegerLiteralExpression { Value = 0 } [UNPARENTED]
//@[00:0000) |       | └─FunctionCallExpression { Name = split } [UNPARENTED]
//@[00:0000) |       |   ├─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |       |   | └─FunctionCallExpression { Name = deployment } [UNPARENTED]
//@[00:0000) |       |   └─StringLiteralExpression { Value = / } [UNPARENTED]
//@[00:0000) |       └─FunctionCallExpression { Name = format } [UNPARENTED]
//@[00:0000) |         ├─StringLiteralExpression { Value = publishedWithFeatureEnabled-{0} } [UNPARENTED]
//@[00:0000) |         └─FunctionCallExpression { Name = uniqueString } [UNPARENTED]
//@[00:0000) |           ├─StringLiteralExpression { Value = publishedWithFeatureEnabled } [UNPARENTED]
//@[00:0000) |           └─PropertyAccessExpression { PropertyName = name } [UNPARENTED]
//@[00:0000) |             └─FunctionCallExpression { Name = deployment } [UNPARENTED]
param names array
//@[00:0017) ├─DeclaredParameterExpression { Name = names }
//@[12:0017) | └─AmbientTypeReferenceExpression { Name = array }

// names
module explicitName 'modules/leaf.bicep' = {
//@[00:0065) ├─DeclaredModuleExpression
//@[43:0065) | └─ObjectExpression
  name: 'explicit'
//@[02:0018) |   └─ObjectPropertyExpression
//@[02:0006) |     ├─StringLiteralExpression { Value = name }
//@[08:0018) |     └─FunctionCallExpression { Name = format }
//@[08:0018) |       └─StringLiteralExpression { Value = explicit }
}

module generatedName 'modules/leaf.bicep' = {}
//@[00:0046) ├─DeclaredModuleExpression
//@[44:0046) | └─ObjectExpression

// nested modules: 'leaf.bicep' is only stored once in the root template's artifacts
module nested 'modules/parent.bicep' = {
//@[00:0094) ├─DeclaredModuleExpression
//@[39:0094) | ├─ObjectExpression
  params: {
//@[10:0051) | ├─ObjectExpression
    text: explicitName.outputs.text
//@[04:0035) | | └─ObjectPropertyExpression
//@[04:0008) | |   ├─StringLiteralExpression { Value = text }
//@[10:0035) | |   └─ModuleOutputPropertyAccessExpression { PropertyName = text }
//@[10:0030) | |     └─PropertyAccessExpression { PropertyName = outputs }
//@[10:0022) | |       └─ModuleReferenceExpression
  }
}

// conditions, loops and dependencies
module conditional 'modules/leaf.bicep' = if (deployConditional) {
//@[00:0105) ├─DeclaredModuleExpression
//@[46:0063) | ├─ConditionExpression
//@[46:0063) | | ├─ParametersReferenceExpression { Parameter = deployConditional }
//@[65:0105) | | └─ObjectExpression
  dependsOn: [
    generatedName
  ]
}

module loop 'modules/leaf.bicep' = [for (name, i) in names: {
//@[00:0104) ├─DeclaredModuleExpression
//@[35:0104) | ├─ForLoopExpression
//@[53:0058) | | ├─ParametersReferenceExpression { Parameter = names }
//@[60:0103) | | └─ObjectExpression
//@[53:0058) |       | └─ParametersReferenceExpression { Parameter = names }
  params: {
//@[10:0039) | └─ObjectExpression
    text: '${name}${i}'
//@[04:0023) |   └─ObjectPropertyExpression
//@[04:0008) |     ├─StringLiteralExpression { Value = text }
//@[10:0023) |     └─InterpolatedStringExpression
//@[13:0017) |       ├─ArrayAccessExpression
//@[13:0017) |       | ├─CopyIndexExpression
//@[20:0021) |       └─CopyIndexExpression
  }
}]

// scopes
module otherResourceGroup 'modules/leaf.bicep' = {
//@[00:0087) ├─DeclaredModuleExpression
//@[49:0087) | └─ObjectExpression
  scope: resourceGroup('other-rg')
}

module otherSubscriptionResourceGroup 'modules/leaf.bicep' = {
//@[00:0139) ├─DeclaredModuleExpression
//@[61:0139) | └─ObjectExpression
  scope: resourceGroup('ee44cd78-68c6-43d9-874e-e684ec8d1191', 'other-rg')
}

module subscriptionScope 'modules/subscription.bicep' = {
//@[00:0083) ├─DeclaredModuleExpression
//@[56:0083) | └─ObjectExpression
  scope: subscription()
}

module tenantScope 'modules/tenant.bicep' = {
//@[00:0065) ├─DeclaredModuleExpression
//@[44:0065) | └─ObjectExpression
  scope: tenant()
}

// published modules: compiled from 'modules/parent.bicep' with the feature disabled and enabled
module publishedWithFeatureDisabled 'modules/publishedWithFeatureDisabled.json' = {}
//@[00:0084) ├─DeclaredModuleExpression
//@[82:0084) | └─ObjectExpression

module publishedWithFeatureEnabled 'modules/publishedWithFeatureEnabled.json' = {}
//@[00:0082) ├─DeclaredModuleExpression
//@[80:0082) | └─ObjectExpression

output nestedText string = nested.outputs.text
//@[00:0046) ├─DeclaredOutputExpression { Name = nestedText }
//@[18:0024) | ├─AmbientTypeReferenceExpression { Name = string }
//@[27:0046) | └─ModuleOutputPropertyAccessExpression { PropertyName = text }
//@[27:0041) |   └─PropertyAccessExpression { PropertyName = outputs }
//@[27:0033) |     └─ModuleReferenceExpression
output loopText string = loop[0].outputs.text
//@[00:0045) ├─DeclaredOutputExpression { Name = loopText }
//@[16:0022) | ├─AmbientTypeReferenceExpression { Name = string }
//@[25:0045) | └─ModuleOutputPropertyAccessExpression { PropertyName = text }
//@[25:0040) |   └─PropertyAccessExpression { PropertyName = outputs }
//@[25:0032) |     └─ModuleReferenceExpression

@secure()
//@[00:0060) └─DeclaredOutputExpression { Name = secret }
//@[01:0009)   ├─FunctionCallExpression { Name = secure }
output secret string = explicitName.outputs.secret
//@[14:0020)   ├─AmbientTypeReferenceExpression { Name = string }
//@[23:0050)   └─ModuleOutputPropertyAccessExpression { PropertyName = secret }
//@[23:0043)     └─PropertyAccessExpression { PropertyName = outputs }
//@[23:0035)       └─ModuleReferenceExpression


param deployConditional bool
param names array
//@[12:17) [use-user-defined-types (Warning)] Use user-defined types instead of 'object' or 'array'. (bicep core linter https://aka.ms/bicep/linter-diagnostics#use-user-defined-types) |array|

// names
module explicitName 'modules/leaf.bicep' = {
  name: 'explicit'
}

module generatedName 'modules/leaf.bicep' = {}

// nested modules: 'leaf.bicep' is only stored once in the root template's artifacts
module nested 'modules/parent.bicep' = {
  params: {
    text: explicitName.outputs.text
  }
}

// conditions, loops and dependencies
module conditional 'modules/leaf.bicep' = if (deployConditional) {
  dependsOn: [
    generatedName
  ]
}

module loop 'modules/leaf.bicep' = [for (name, i) in names: {
  params: {
    text: '${name}${i}'
  }
}]

// scopes
module otherResourceGroup 'modules/leaf.bicep' = {
  scope: resourceGroup('other-rg')
}

module otherSubscriptionResourceGroup 'modules/leaf.bicep' = {
  scope: resourceGroup('ee44cd78-68c6-43d9-874e-e684ec8d1191', 'other-rg')
}

module subscriptionScope 'modules/subscription.bicep' = {
  scope: subscription()
}

module tenantScope 'modules/tenant.bicep' = {
  scope: tenant()
}

// published modules: compiled from 'modules/parent.bicep' with the feature disabled and enabled
module publishedWithFeatureDisabled 'modules/publishedWithFeatureDisabled.json' = {}

module publishedWithFeatureEnabled 'modules/publishedWithFeatureEnabled.json' = {}

output nestedText string = nested.outputs.text
output loopText string = loop[0].outputs.text

@secure()
output secret string = explicitName.outputs.secret


param deployConditional bool
//@[06:23) Parameter deployConditional. Type: bool. Declaration start char: 0, length: 28
param names array
//@[06:11) Parameter names. Type: array. Declaration start char: 0, length: 17

// names
module explicitName 'modules/leaf.bicep' = {
//@[07:19) Module explicitName. Type: module. Declaration start char: 0, length: 65
  name: 'explicit'
}

module generatedName 'modules/leaf.bicep' = {}
//@[07:20) Module generatedName. Type: module. Declaration start char: 0, length: 46

// nested modules: 'leaf.bicep' is only stored once in the root template's artifacts
module nested 'modules/parent.bicep' = {
//@[07:13) Module nested. Type: module. Declaration start char: 0, length: 94
  params: {
    text: explicitName.outputs.text
  }
}

// conditions, loops and dependencies
module conditional 'modules/leaf.bicep' = if (deployConditional) {
//@[07:18) Module conditional. Type: module. Declaration start char: 0, length: 105
  dependsOn: [
    generatedName
  ]
}

module loop 'modules/leaf.bicep' = [for (name, i) in names: {
//@[41:45) Local name. Type: any. Declaration start char: 41, length: 4
//@[47:48) Local i. Type: int. Declaration start char: 47, length: 1
//@[07:11) Module loop. Type: module[]. Declaration start char: 0, length: 104
  params: {
    text: '${name}${i}'
  }
}]

// scopes
module otherResourceGroup 'modules/leaf.bicep' = {
//@[07:25) Module otherResourceGroup. Type: module. Declaration start char: 0, length: 87
  scope: resourceGroup('other-rg')
}

module otherSubscriptionResourceGroup 'modules/leaf.bicep' = {
//@[07:37) Module otherSubscriptionResourceGroup. Type: module. Declaration start char: 0, length: 139
  scope: resourceGroup('ee44cd78-68c6-43d9-874e-e684ec8d1191', 'other-rg')
}

module subscriptionScope 'modules/subscription.bicep' = {
//@[07:24) Module subscriptionScope. Type: module. Declaration start char: 0, length: 83
  scope: subscription()
}

module tenantScope 'modules/tenant.bicep' = {
//@[07:18) Module tenantScope. Type: module. Declaration start char: 0, length: 65
  scope: tenant()
}

// published modules: compiled from 'modules/parent.bicep' with the feature disabled and enabled
module publishedWithFeatureDisabled 'modules/publishedWithFeatureDisabled.json' = {}
//@[07:35) Module publishedWithFeatureDisabled. Type: module. Declaration start char: 0, length: 84

module publishedWithFeatureEnabled 'modules/publishedWithFeatureEnabled.json' = {}
//@[07:34) Module publishedWithFeatureEnabled. Type: module. Declaration start char: 0, length: 82

output nestedText string = nested.outputs.text
//@[07:17) Output nestedText. Type: string. Declaration start char: 0, length: 46
output loopText string = loop[0].outputs.text
//@[07:15) Output loopText. Type: string. Declaration start char: 0, length: 45

@secure()
output secret string = explicitName.outputs.secret
//@[07:13) Output secret. Type: string. Declaration start char: 0, length: 60


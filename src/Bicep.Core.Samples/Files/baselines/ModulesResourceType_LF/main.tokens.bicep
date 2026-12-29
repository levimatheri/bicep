param deployConditional bool
//@[00:05) Identifier |param|
//@[06:23) Identifier |deployConditional|
//@[24:28) Identifier |bool|
//@[28:29) NewLine |\n|
param names array
//@[00:05) Identifier |param|
//@[06:11) Identifier |names|
//@[12:17) Identifier |array|
//@[17:19) NewLine |\n\n|

// names
//@[08:09) NewLine |\n|
module explicitName 'modules/leaf.bicep' = {
//@[00:06) Identifier |module|
//@[07:19) Identifier |explicitName|
//@[20:40) StringComplete |'modules/leaf.bicep'|
//@[41:42) Assignment |=|
//@[43:44) LeftBrace |{|
//@[44:45) NewLine |\n|
  name: 'explicit'
//@[02:06) Identifier |name|
//@[06:07) Colon |:|
//@[08:18) StringComplete |'explicit'|
//@[18:19) NewLine |\n|
}
//@[00:01) RightBrace |}|
//@[01:03) NewLine |\n\n|

module generatedName 'modules/leaf.bicep' = {}
//@[00:06) Identifier |module|
//@[07:20) Identifier |generatedName|
//@[21:41) StringComplete |'modules/leaf.bicep'|
//@[42:43) Assignment |=|
//@[44:45) LeftBrace |{|
//@[45:46) RightBrace |}|
//@[46:48) NewLine |\n\n|

// nested modules: 'leaf.bicep' is only stored once in the root template's artifacts
//@[84:85) NewLine |\n|
module nested 'modules/parent.bicep' = {
//@[00:06) Identifier |module|
//@[07:13) Identifier |nested|
//@[14:36) StringComplete |'modules/parent.bicep'|
//@[37:38) Assignment |=|
//@[39:40) LeftBrace |{|
//@[40:41) NewLine |\n|
  params: {
//@[02:08) Identifier |params|
//@[08:09) Colon |:|
//@[10:11) LeftBrace |{|
//@[11:12) NewLine |\n|
    text: explicitName.outputs.text
//@[04:08) Identifier |text|
//@[08:09) Colon |:|
//@[10:22) Identifier |explicitName|
//@[22:23) Dot |.|
//@[23:30) Identifier |outputs|
//@[30:31) Dot |.|
//@[31:35) Identifier |text|
//@[35:36) NewLine |\n|
  }
//@[02:03) RightBrace |}|
//@[03:04) NewLine |\n|
}
//@[00:01) RightBrace |}|
//@[01:03) NewLine |\n\n|

// conditions, loops and dependencies
//@[37:38) NewLine |\n|
module conditional 'modules/leaf.bicep' = if (deployConditional) {
//@[00:06) Identifier |module|
//@[07:18) Identifier |conditional|
//@[19:39) StringComplete |'modules/leaf.bicep'|
//@[40:41) Assignment |=|
//@[42:44) Identifier |if|
//@[45:46) LeftParen |(|
//@[46:63) Identifier |deployConditional|
//@[63:64) RightParen |)|
//@[65:66) LeftBrace |{|
//@[66:67) NewLine |\n|
  dependsOn: [
//@[02:11) Identifier |dependsOn|
//@[11:12) Colon |:|
//@[13:14) LeftSquare |[|
//@[14:15) NewLine |\n|
    generatedName
//@[04:17) Identifier |generatedName|
//@[17:18) NewLine |\n|
  ]
//@[02:03) RightSquare |]|
//@[03:04) NewLine |\n|
}
//@[00:01) RightBrace |}|
//@[01:03) NewLine |\n\n|

module loop 'modules/leaf.bicep' = [for (name, i) in names: {
//@[00:06) Identifier |module|
//@[07:11) Identifier |loop|
//@[12:32) StringComplete |'modules/leaf.bicep'|
//@[33:34) Assignment |=|
//@[35:36) LeftSquare |[|
//@[36:39) Identifier |for|
//@[40:41) LeftParen |(|
//@[41:45) Identifier |name|
//@[45:46) Comma |,|
//@[47:48) Identifier |i|
//@[48:49) RightParen |)|
//@[50:52) Identifier |in|
//@[53:58) Identifier |names|
//@[58:59) Colon |:|
//@[60:61) LeftBrace |{|
//@[61:62) NewLine |\n|
  params: {
//@[02:08) Identifier |params|
//@[08:09) Colon |:|
//@[10:11) LeftBrace |{|
//@[11:12) NewLine |\n|
    text: '${name}${i}'
//@[04:08) Identifier |text|
//@[08:09) Colon |:|
//@[10:13) StringLeftPiece |'${|
//@[13:17) Identifier |name|
//@[17:20) StringMiddlePiece |}${|
//@[20:21) Identifier |i|
//@[21:23) StringRightPiece |}'|
//@[23:24) NewLine |\n|
  }
//@[02:03) RightBrace |}|
//@[03:04) NewLine |\n|
}]
//@[00:01) RightBrace |}|
//@[01:02) RightSquare |]|
//@[02:04) NewLine |\n\n|

// scopes
//@[09:10) NewLine |\n|
module otherResourceGroup 'modules/leaf.bicep' = {
//@[00:06) Identifier |module|
//@[07:25) Identifier |otherResourceGroup|
//@[26:46) StringComplete |'modules/leaf.bicep'|
//@[47:48) Assignment |=|
//@[49:50) LeftBrace |{|
//@[50:51) NewLine |\n|
  scope: resourceGroup('other-rg')
//@[02:07) Identifier |scope|
//@[07:08) Colon |:|
//@[09:22) Identifier |resourceGroup|
//@[22:23) LeftParen |(|
//@[23:33) StringComplete |'other-rg'|
//@[33:34) RightParen |)|
//@[34:35) NewLine |\n|
}
//@[00:01) RightBrace |}|
//@[01:03) NewLine |\n\n|

module otherSubscriptionResourceGroup 'modules/leaf.bicep' = {
//@[00:06) Identifier |module|
//@[07:37) Identifier |otherSubscriptionResourceGroup|
//@[38:58) StringComplete |'modules/leaf.bicep'|
//@[59:60) Assignment |=|
//@[61:62) LeftBrace |{|
//@[62:63) NewLine |\n|
  scope: resourceGroup('ee44cd78-68c6-43d9-874e-e684ec8d1191', 'other-rg')
//@[02:07) Identifier |scope|
//@[07:08) Colon |:|
//@[09:22) Identifier |resourceGroup|
//@[22:23) LeftParen |(|
//@[23:61) StringComplete |'ee44cd78-68c6-43d9-874e-e684ec8d1191'|
//@[61:62) Comma |,|
//@[63:73) StringComplete |'other-rg'|
//@[73:74) RightParen |)|
//@[74:75) NewLine |\n|
}
//@[00:01) RightBrace |}|
//@[01:03) NewLine |\n\n|

module subscriptionScope 'modules/subscription.bicep' = {
//@[00:06) Identifier |module|
//@[07:24) Identifier |subscriptionScope|
//@[25:53) StringComplete |'modules/subscription.bicep'|
//@[54:55) Assignment |=|
//@[56:57) LeftBrace |{|
//@[57:58) NewLine |\n|
  scope: subscription()
//@[02:07) Identifier |scope|
//@[07:08) Colon |:|
//@[09:21) Identifier |subscription|
//@[21:22) LeftParen |(|
//@[22:23) RightParen |)|
//@[23:24) NewLine |\n|
}
//@[00:01) RightBrace |}|
//@[01:03) NewLine |\n\n|

module tenantScope 'modules/tenant.bicep' = {
//@[00:06) Identifier |module|
//@[07:18) Identifier |tenantScope|
//@[19:41) StringComplete |'modules/tenant.bicep'|
//@[42:43) Assignment |=|
//@[44:45) LeftBrace |{|
//@[45:46) NewLine |\n|
  scope: tenant()
//@[02:07) Identifier |scope|
//@[07:08) Colon |:|
//@[09:15) Identifier |tenant|
//@[15:16) LeftParen |(|
//@[16:17) RightParen |)|
//@[17:18) NewLine |\n|
}
//@[00:01) RightBrace |}|
//@[01:03) NewLine |\n\n|

// published modules: compiled from 'modules/parent.bicep' with the feature disabled and enabled
//@[96:97) NewLine |\n|
module publishedWithFeatureDisabled 'modules/publishedWithFeatureDisabled.json' = {}
//@[00:06) Identifier |module|
//@[07:35) Identifier |publishedWithFeatureDisabled|
//@[36:79) StringComplete |'modules/publishedWithFeatureDisabled.json'|
//@[80:81) Assignment |=|
//@[82:83) LeftBrace |{|
//@[83:84) RightBrace |}|
//@[84:86) NewLine |\n\n|

module publishedWithFeatureEnabled 'modules/publishedWithFeatureEnabled.json' = {}
//@[00:06) Identifier |module|
//@[07:34) Identifier |publishedWithFeatureEnabled|
//@[35:77) StringComplete |'modules/publishedWithFeatureEnabled.json'|
//@[78:79) Assignment |=|
//@[80:81) LeftBrace |{|
//@[81:82) RightBrace |}|
//@[82:84) NewLine |\n\n|

output nestedText string = nested.outputs.text
//@[00:06) Identifier |output|
//@[07:17) Identifier |nestedText|
//@[18:24) Identifier |string|
//@[25:26) Assignment |=|
//@[27:33) Identifier |nested|
//@[33:34) Dot |.|
//@[34:41) Identifier |outputs|
//@[41:42) Dot |.|
//@[42:46) Identifier |text|
//@[46:47) NewLine |\n|
output loopText string = loop[0].outputs.text
//@[00:06) Identifier |output|
//@[07:15) Identifier |loopText|
//@[16:22) Identifier |string|
//@[23:24) Assignment |=|
//@[25:29) Identifier |loop|
//@[29:30) LeftSquare |[|
//@[30:31) Integer |0|
//@[31:32) RightSquare |]|
//@[32:33) Dot |.|
//@[33:40) Identifier |outputs|
//@[40:41) Dot |.|
//@[41:45) Identifier |text|
//@[45:47) NewLine |\n\n|

@secure()
//@[00:01) At |@|
//@[01:07) Identifier |secure|
//@[07:08) LeftParen |(|
//@[08:09) RightParen |)|
//@[09:10) NewLine |\n|
output secret string = explicitName.outputs.secret
//@[00:06) Identifier |output|
//@[07:13) Identifier |secret|
//@[14:20) Identifier |string|
//@[21:22) Assignment |=|
//@[23:35) Identifier |explicitName|
//@[35:36) Dot |.|
//@[36:43) Identifier |outputs|
//@[43:44) Dot |.|
//@[44:50) Identifier |secret|
//@[50:51) NewLine |\n|

//@[00:00) EndOfFile ||

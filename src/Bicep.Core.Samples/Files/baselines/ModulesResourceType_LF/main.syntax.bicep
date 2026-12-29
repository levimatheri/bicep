param deployConditional bool
//@[00:1418) ProgramSyntax
//@[00:0028) ├─ParameterDeclarationSyntax
//@[00:0005) | ├─Token(Identifier) |param|
//@[06:0023) | ├─IdentifierSyntax
//@[06:0023) | | └─Token(Identifier) |deployConditional|
//@[24:0028) | └─TypeVariableAccessSyntax
//@[24:0028) |   └─IdentifierSyntax
//@[24:0028) |     └─Token(Identifier) |bool|
//@[28:0029) ├─Token(NewLine) |\n|
param names array
//@[00:0017) ├─ParameterDeclarationSyntax
//@[00:0005) | ├─Token(Identifier) |param|
//@[06:0011) | ├─IdentifierSyntax
//@[06:0011) | | └─Token(Identifier) |names|
//@[12:0017) | └─TypeVariableAccessSyntax
//@[12:0017) |   └─IdentifierSyntax
//@[12:0017) |     └─Token(Identifier) |array|
//@[17:0019) ├─Token(NewLine) |\n\n|

// names
//@[08:0009) ├─Token(NewLine) |\n|
module explicitName 'modules/leaf.bicep' = {
//@[00:0065) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0019) | ├─IdentifierSyntax
//@[07:0019) | | └─Token(Identifier) |explicitName|
//@[20:0040) | ├─StringSyntax
//@[20:0040) | | └─Token(StringComplete) |'modules/leaf.bicep'|
//@[41:0042) | ├─Token(Assignment) |=|
//@[43:0065) | └─ObjectSyntax
//@[43:0044) |   ├─Token(LeftBrace) |{|
//@[44:0045) |   ├─Token(NewLine) |\n|
  name: 'explicit'
//@[02:0018) |   ├─ObjectPropertySyntax
//@[02:0006) |   | ├─IdentifierSyntax
//@[02:0006) |   | | └─Token(Identifier) |name|
//@[06:0007) |   | ├─Token(Colon) |:|
//@[08:0018) |   | └─StringSyntax
//@[08:0018) |   |   └─Token(StringComplete) |'explicit'|
//@[18:0019) |   ├─Token(NewLine) |\n|
}
//@[00:0001) |   └─Token(RightBrace) |}|
//@[01:0003) ├─Token(NewLine) |\n\n|

module generatedName 'modules/leaf.bicep' = {}
//@[00:0046) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0020) | ├─IdentifierSyntax
//@[07:0020) | | └─Token(Identifier) |generatedName|
//@[21:0041) | ├─StringSyntax
//@[21:0041) | | └─Token(StringComplete) |'modules/leaf.bicep'|
//@[42:0043) | ├─Token(Assignment) |=|
//@[44:0046) | └─ObjectSyntax
//@[44:0045) |   ├─Token(LeftBrace) |{|
//@[45:0046) |   └─Token(RightBrace) |}|
//@[46:0048) ├─Token(NewLine) |\n\n|

// nested modules: 'leaf.bicep' is only stored once in the root template's artifacts
//@[84:0085) ├─Token(NewLine) |\n|
module nested 'modules/parent.bicep' = {
//@[00:0094) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0013) | ├─IdentifierSyntax
//@[07:0013) | | └─Token(Identifier) |nested|
//@[14:0036) | ├─StringSyntax
//@[14:0036) | | └─Token(StringComplete) |'modules/parent.bicep'|
//@[37:0038) | ├─Token(Assignment) |=|
//@[39:0094) | └─ObjectSyntax
//@[39:0040) |   ├─Token(LeftBrace) |{|
//@[40:0041) |   ├─Token(NewLine) |\n|
  params: {
//@[02:0051) |   ├─ObjectPropertySyntax
//@[02:0008) |   | ├─IdentifierSyntax
//@[02:0008) |   | | └─Token(Identifier) |params|
//@[08:0009) |   | ├─Token(Colon) |:|
//@[10:0051) |   | └─ObjectSyntax
//@[10:0011) |   |   ├─Token(LeftBrace) |{|
//@[11:0012) |   |   ├─Token(NewLine) |\n|
    text: explicitName.outputs.text
//@[04:0035) |   |   ├─ObjectPropertySyntax
//@[04:0008) |   |   | ├─IdentifierSyntax
//@[04:0008) |   |   | | └─Token(Identifier) |text|
//@[08:0009) |   |   | ├─Token(Colon) |:|
//@[10:0035) |   |   | └─PropertyAccessSyntax
//@[10:0030) |   |   |   ├─PropertyAccessSyntax
//@[10:0022) |   |   |   | ├─VariableAccessSyntax
//@[10:0022) |   |   |   | | └─IdentifierSyntax
//@[10:0022) |   |   |   | |   └─Token(Identifier) |explicitName|
//@[22:0023) |   |   |   | ├─Token(Dot) |.|
//@[23:0030) |   |   |   | └─IdentifierSyntax
//@[23:0030) |   |   |   |   └─Token(Identifier) |outputs|
//@[30:0031) |   |   |   ├─Token(Dot) |.|
//@[31:0035) |   |   |   └─IdentifierSyntax
//@[31:0035) |   |   |     └─Token(Identifier) |text|
//@[35:0036) |   |   ├─Token(NewLine) |\n|
  }
//@[02:0003) |   |   └─Token(RightBrace) |}|
//@[03:0004) |   ├─Token(NewLine) |\n|
}
//@[00:0001) |   └─Token(RightBrace) |}|
//@[01:0003) ├─Token(NewLine) |\n\n|

// conditions, loops and dependencies
//@[37:0038) ├─Token(NewLine) |\n|
module conditional 'modules/leaf.bicep' = if (deployConditional) {
//@[00:0105) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0018) | ├─IdentifierSyntax
//@[07:0018) | | └─Token(Identifier) |conditional|
//@[19:0039) | ├─StringSyntax
//@[19:0039) | | └─Token(StringComplete) |'modules/leaf.bicep'|
//@[40:0041) | ├─Token(Assignment) |=|
//@[42:0105) | └─IfConditionSyntax
//@[42:0044) |   ├─Token(Identifier) |if|
//@[45:0064) |   ├─ParenthesizedExpressionSyntax
//@[45:0046) |   | ├─Token(LeftParen) |(|
//@[46:0063) |   | ├─VariableAccessSyntax
//@[46:0063) |   | | └─IdentifierSyntax
//@[46:0063) |   | |   └─Token(Identifier) |deployConditional|
//@[63:0064) |   | └─Token(RightParen) |)|
//@[65:0105) |   └─ObjectSyntax
//@[65:0066) |     ├─Token(LeftBrace) |{|
//@[66:0067) |     ├─Token(NewLine) |\n|
  dependsOn: [
//@[02:0036) |     ├─ObjectPropertySyntax
//@[02:0011) |     | ├─IdentifierSyntax
//@[02:0011) |     | | └─Token(Identifier) |dependsOn|
//@[11:0012) |     | ├─Token(Colon) |:|
//@[13:0036) |     | └─ArraySyntax
//@[13:0014) |     |   ├─Token(LeftSquare) |[|
//@[14:0015) |     |   ├─Token(NewLine) |\n|
    generatedName
//@[04:0017) |     |   ├─ArrayItemSyntax
//@[04:0017) |     |   | └─VariableAccessSyntax
//@[04:0017) |     |   |   └─IdentifierSyntax
//@[04:0017) |     |   |     └─Token(Identifier) |generatedName|
//@[17:0018) |     |   ├─Token(NewLine) |\n|
  ]
//@[02:0003) |     |   └─Token(RightSquare) |]|
//@[03:0004) |     ├─Token(NewLine) |\n|
}
//@[00:0001) |     └─Token(RightBrace) |}|
//@[01:0003) ├─Token(NewLine) |\n\n|

module loop 'modules/leaf.bicep' = [for (name, i) in names: {
//@[00:0104) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0011) | ├─IdentifierSyntax
//@[07:0011) | | └─Token(Identifier) |loop|
//@[12:0032) | ├─StringSyntax
//@[12:0032) | | └─Token(StringComplete) |'modules/leaf.bicep'|
//@[33:0034) | ├─Token(Assignment) |=|
//@[35:0104) | └─ForSyntax
//@[35:0036) |   ├─Token(LeftSquare) |[|
//@[36:0039) |   ├─Token(Identifier) |for|
//@[40:0049) |   ├─VariableBlockSyntax
//@[40:0041) |   | ├─Token(LeftParen) |(|
//@[41:0045) |   | ├─LocalVariableSyntax
//@[41:0045) |   | | └─IdentifierSyntax
//@[41:0045) |   | |   └─Token(Identifier) |name|
//@[45:0046) |   | ├─Token(Comma) |,|
//@[47:0048) |   | ├─LocalVariableSyntax
//@[47:0048) |   | | └─IdentifierSyntax
//@[47:0048) |   | |   └─Token(Identifier) |i|
//@[48:0049) |   | └─Token(RightParen) |)|
//@[50:0052) |   ├─Token(Identifier) |in|
//@[53:0058) |   ├─VariableAccessSyntax
//@[53:0058) |   | └─IdentifierSyntax
//@[53:0058) |   |   └─Token(Identifier) |names|
//@[58:0059) |   ├─Token(Colon) |:|
//@[60:0103) |   ├─ObjectSyntax
//@[60:0061) |   | ├─Token(LeftBrace) |{|
//@[61:0062) |   | ├─Token(NewLine) |\n|
  params: {
//@[02:0039) |   | ├─ObjectPropertySyntax
//@[02:0008) |   | | ├─IdentifierSyntax
//@[02:0008) |   | | | └─Token(Identifier) |params|
//@[08:0009) |   | | ├─Token(Colon) |:|
//@[10:0039) |   | | └─ObjectSyntax
//@[10:0011) |   | |   ├─Token(LeftBrace) |{|
//@[11:0012) |   | |   ├─Token(NewLine) |\n|
    text: '${name}${i}'
//@[04:0023) |   | |   ├─ObjectPropertySyntax
//@[04:0008) |   | |   | ├─IdentifierSyntax
//@[04:0008) |   | |   | | └─Token(Identifier) |text|
//@[08:0009) |   | |   | ├─Token(Colon) |:|
//@[10:0023) |   | |   | └─StringSyntax
//@[10:0013) |   | |   |   ├─Token(StringLeftPiece) |'${|
//@[13:0017) |   | |   |   ├─VariableAccessSyntax
//@[13:0017) |   | |   |   | └─IdentifierSyntax
//@[13:0017) |   | |   |   |   └─Token(Identifier) |name|
//@[17:0020) |   | |   |   ├─Token(StringMiddlePiece) |}${|
//@[20:0021) |   | |   |   ├─VariableAccessSyntax
//@[20:0021) |   | |   |   | └─IdentifierSyntax
//@[20:0021) |   | |   |   |   └─Token(Identifier) |i|
//@[21:0023) |   | |   |   └─Token(StringRightPiece) |}'|
//@[23:0024) |   | |   ├─Token(NewLine) |\n|
  }
//@[02:0003) |   | |   └─Token(RightBrace) |}|
//@[03:0004) |   | ├─Token(NewLine) |\n|
}]
//@[00:0001) |   | └─Token(RightBrace) |}|
//@[01:0002) |   └─Token(RightSquare) |]|
//@[02:0004) ├─Token(NewLine) |\n\n|

// scopes
//@[09:0010) ├─Token(NewLine) |\n|
module otherResourceGroup 'modules/leaf.bicep' = {
//@[00:0087) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0025) | ├─IdentifierSyntax
//@[07:0025) | | └─Token(Identifier) |otherResourceGroup|
//@[26:0046) | ├─StringSyntax
//@[26:0046) | | └─Token(StringComplete) |'modules/leaf.bicep'|
//@[47:0048) | ├─Token(Assignment) |=|
//@[49:0087) | └─ObjectSyntax
//@[49:0050) |   ├─Token(LeftBrace) |{|
//@[50:0051) |   ├─Token(NewLine) |\n|
  scope: resourceGroup('other-rg')
//@[02:0034) |   ├─ObjectPropertySyntax
//@[02:0007) |   | ├─IdentifierSyntax
//@[02:0007) |   | | └─Token(Identifier) |scope|
//@[07:0008) |   | ├─Token(Colon) |:|
//@[09:0034) |   | └─FunctionCallSyntax
//@[09:0022) |   |   ├─IdentifierSyntax
//@[09:0022) |   |   | └─Token(Identifier) |resourceGroup|
//@[22:0023) |   |   ├─Token(LeftParen) |(|
//@[23:0033) |   |   ├─FunctionArgumentSyntax
//@[23:0033) |   |   | └─StringSyntax
//@[23:0033) |   |   |   └─Token(StringComplete) |'other-rg'|
//@[33:0034) |   |   └─Token(RightParen) |)|
//@[34:0035) |   ├─Token(NewLine) |\n|
}
//@[00:0001) |   └─Token(RightBrace) |}|
//@[01:0003) ├─Token(NewLine) |\n\n|

module otherSubscriptionResourceGroup 'modules/leaf.bicep' = {
//@[00:0139) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0037) | ├─IdentifierSyntax
//@[07:0037) | | └─Token(Identifier) |otherSubscriptionResourceGroup|
//@[38:0058) | ├─StringSyntax
//@[38:0058) | | └─Token(StringComplete) |'modules/leaf.bicep'|
//@[59:0060) | ├─Token(Assignment) |=|
//@[61:0139) | └─ObjectSyntax
//@[61:0062) |   ├─Token(LeftBrace) |{|
//@[62:0063) |   ├─Token(NewLine) |\n|
  scope: resourceGroup('ee44cd78-68c6-43d9-874e-e684ec8d1191', 'other-rg')
//@[02:0074) |   ├─ObjectPropertySyntax
//@[02:0007) |   | ├─IdentifierSyntax
//@[02:0007) |   | | └─Token(Identifier) |scope|
//@[07:0008) |   | ├─Token(Colon) |:|
//@[09:0074) |   | └─FunctionCallSyntax
//@[09:0022) |   |   ├─IdentifierSyntax
//@[09:0022) |   |   | └─Token(Identifier) |resourceGroup|
//@[22:0023) |   |   ├─Token(LeftParen) |(|
//@[23:0061) |   |   ├─FunctionArgumentSyntax
//@[23:0061) |   |   | └─StringSyntax
//@[23:0061) |   |   |   └─Token(StringComplete) |'ee44cd78-68c6-43d9-874e-e684ec8d1191'|
//@[61:0062) |   |   ├─Token(Comma) |,|
//@[63:0073) |   |   ├─FunctionArgumentSyntax
//@[63:0073) |   |   | └─StringSyntax
//@[63:0073) |   |   |   └─Token(StringComplete) |'other-rg'|
//@[73:0074) |   |   └─Token(RightParen) |)|
//@[74:0075) |   ├─Token(NewLine) |\n|
}
//@[00:0001) |   └─Token(RightBrace) |}|
//@[01:0003) ├─Token(NewLine) |\n\n|

module subscriptionScope 'modules/subscription.bicep' = {
//@[00:0083) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0024) | ├─IdentifierSyntax
//@[07:0024) | | └─Token(Identifier) |subscriptionScope|
//@[25:0053) | ├─StringSyntax
//@[25:0053) | | └─Token(StringComplete) |'modules/subscription.bicep'|
//@[54:0055) | ├─Token(Assignment) |=|
//@[56:0083) | └─ObjectSyntax
//@[56:0057) |   ├─Token(LeftBrace) |{|
//@[57:0058) |   ├─Token(NewLine) |\n|
  scope: subscription()
//@[02:0023) |   ├─ObjectPropertySyntax
//@[02:0007) |   | ├─IdentifierSyntax
//@[02:0007) |   | | └─Token(Identifier) |scope|
//@[07:0008) |   | ├─Token(Colon) |:|
//@[09:0023) |   | └─FunctionCallSyntax
//@[09:0021) |   |   ├─IdentifierSyntax
//@[09:0021) |   |   | └─Token(Identifier) |subscription|
//@[21:0022) |   |   ├─Token(LeftParen) |(|
//@[22:0023) |   |   └─Token(RightParen) |)|
//@[23:0024) |   ├─Token(NewLine) |\n|
}
//@[00:0001) |   └─Token(RightBrace) |}|
//@[01:0003) ├─Token(NewLine) |\n\n|

module tenantScope 'modules/tenant.bicep' = {
//@[00:0065) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0018) | ├─IdentifierSyntax
//@[07:0018) | | └─Token(Identifier) |tenantScope|
//@[19:0041) | ├─StringSyntax
//@[19:0041) | | └─Token(StringComplete) |'modules/tenant.bicep'|
//@[42:0043) | ├─Token(Assignment) |=|
//@[44:0065) | └─ObjectSyntax
//@[44:0045) |   ├─Token(LeftBrace) |{|
//@[45:0046) |   ├─Token(NewLine) |\n|
  scope: tenant()
//@[02:0017) |   ├─ObjectPropertySyntax
//@[02:0007) |   | ├─IdentifierSyntax
//@[02:0007) |   | | └─Token(Identifier) |scope|
//@[07:0008) |   | ├─Token(Colon) |:|
//@[09:0017) |   | └─FunctionCallSyntax
//@[09:0015) |   |   ├─IdentifierSyntax
//@[09:0015) |   |   | └─Token(Identifier) |tenant|
//@[15:0016) |   |   ├─Token(LeftParen) |(|
//@[16:0017) |   |   └─Token(RightParen) |)|
//@[17:0018) |   ├─Token(NewLine) |\n|
}
//@[00:0001) |   └─Token(RightBrace) |}|
//@[01:0003) ├─Token(NewLine) |\n\n|

// published modules: compiled from 'modules/parent.bicep' with the feature disabled and enabled
//@[96:0097) ├─Token(NewLine) |\n|
module publishedWithFeatureDisabled 'modules/publishedWithFeatureDisabled.json' = {}
//@[00:0084) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0035) | ├─IdentifierSyntax
//@[07:0035) | | └─Token(Identifier) |publishedWithFeatureDisabled|
//@[36:0079) | ├─StringSyntax
//@[36:0079) | | └─Token(StringComplete) |'modules/publishedWithFeatureDisabled.json'|
//@[80:0081) | ├─Token(Assignment) |=|
//@[82:0084) | └─ObjectSyntax
//@[82:0083) |   ├─Token(LeftBrace) |{|
//@[83:0084) |   └─Token(RightBrace) |}|
//@[84:0086) ├─Token(NewLine) |\n\n|

module publishedWithFeatureEnabled 'modules/publishedWithFeatureEnabled.json' = {}
//@[00:0082) ├─ModuleDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |module|
//@[07:0034) | ├─IdentifierSyntax
//@[07:0034) | | └─Token(Identifier) |publishedWithFeatureEnabled|
//@[35:0077) | ├─StringSyntax
//@[35:0077) | | └─Token(StringComplete) |'modules/publishedWithFeatureEnabled.json'|
//@[78:0079) | ├─Token(Assignment) |=|
//@[80:0082) | └─ObjectSyntax
//@[80:0081) |   ├─Token(LeftBrace) |{|
//@[81:0082) |   └─Token(RightBrace) |}|
//@[82:0084) ├─Token(NewLine) |\n\n|

output nestedText string = nested.outputs.text
//@[00:0046) ├─OutputDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |output|
//@[07:0017) | ├─IdentifierSyntax
//@[07:0017) | | └─Token(Identifier) |nestedText|
//@[18:0024) | ├─TypeVariableAccessSyntax
//@[18:0024) | | └─IdentifierSyntax
//@[18:0024) | |   └─Token(Identifier) |string|
//@[25:0026) | ├─Token(Assignment) |=|
//@[27:0046) | └─PropertyAccessSyntax
//@[27:0041) |   ├─PropertyAccessSyntax
//@[27:0033) |   | ├─VariableAccessSyntax
//@[27:0033) |   | | └─IdentifierSyntax
//@[27:0033) |   | |   └─Token(Identifier) |nested|
//@[33:0034) |   | ├─Token(Dot) |.|
//@[34:0041) |   | └─IdentifierSyntax
//@[34:0041) |   |   └─Token(Identifier) |outputs|
//@[41:0042) |   ├─Token(Dot) |.|
//@[42:0046) |   └─IdentifierSyntax
//@[42:0046) |     └─Token(Identifier) |text|
//@[46:0047) ├─Token(NewLine) |\n|
output loopText string = loop[0].outputs.text
//@[00:0045) ├─OutputDeclarationSyntax
//@[00:0006) | ├─Token(Identifier) |output|
//@[07:0015) | ├─IdentifierSyntax
//@[07:0015) | | └─Token(Identifier) |loopText|
//@[16:0022) | ├─TypeVariableAccessSyntax
//@[16:0022) | | └─IdentifierSyntax
//@[16:0022) | |   └─Token(Identifier) |string|
//@[23:0024) | ├─Token(Assignment) |=|
//@[25:0045) | └─PropertyAccessSyntax
//@[25:0040) |   ├─PropertyAccessSyntax
//@[25:0032) |   | ├─ArrayAccessSyntax
//@[25:0029) |   | | ├─VariableAccessSyntax
//@[25:0029) |   | | | └─IdentifierSyntax
//@[25:0029) |   | | |   └─Token(Identifier) |loop|
//@[29:0030) |   | | ├─Token(LeftSquare) |[|
//@[30:0031) |   | | ├─IntegerLiteralSyntax
//@[30:0031) |   | | | └─Token(Integer) |0|
//@[31:0032) |   | | └─Token(RightSquare) |]|
//@[32:0033) |   | ├─Token(Dot) |.|
//@[33:0040) |   | └─IdentifierSyntax
//@[33:0040) |   |   └─Token(Identifier) |outputs|
//@[40:0041) |   ├─Token(Dot) |.|
//@[41:0045) |   └─IdentifierSyntax
//@[41:0045) |     └─Token(Identifier) |text|
//@[45:0047) ├─Token(NewLine) |\n\n|

@secure()
//@[00:0060) ├─OutputDeclarationSyntax
//@[00:0009) | ├─DecoratorSyntax
//@[00:0001) | | ├─Token(At) |@|
//@[01:0009) | | └─FunctionCallSyntax
//@[01:0007) | |   ├─IdentifierSyntax
//@[01:0007) | |   | └─Token(Identifier) |secure|
//@[07:0008) | |   ├─Token(LeftParen) |(|
//@[08:0009) | |   └─Token(RightParen) |)|
//@[09:0010) | ├─Token(NewLine) |\n|
output secret string = explicitName.outputs.secret
//@[00:0006) | ├─Token(Identifier) |output|
//@[07:0013) | ├─IdentifierSyntax
//@[07:0013) | | └─Token(Identifier) |secret|
//@[14:0020) | ├─TypeVariableAccessSyntax
//@[14:0020) | | └─IdentifierSyntax
//@[14:0020) | |   └─Token(Identifier) |string|
//@[21:0022) | ├─Token(Assignment) |=|
//@[23:0050) | └─PropertyAccessSyntax
//@[23:0043) |   ├─PropertyAccessSyntax
//@[23:0035) |   | ├─VariableAccessSyntax
//@[23:0035) |   | | └─IdentifierSyntax
//@[23:0035) |   | |   └─Token(Identifier) |explicitName|
//@[35:0036) |   | ├─Token(Dot) |.|
//@[36:0043) |   | └─IdentifierSyntax
//@[36:0043) |   |   └─Token(Identifier) |outputs|
//@[43:0044) |   ├─Token(Dot) |.|
//@[44:0050) |   └─IdentifierSyntax
//@[44:0050) |     └─Token(Identifier) |secret|
//@[50:0051) ├─Token(NewLine) |\n|

//@[00:0000) └─Token(EndOfFile) ||

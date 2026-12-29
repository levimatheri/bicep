param deployConditional bool
//@    "deployConditional": {
//@      "type": "bool"
//@    },
param names array
//@    "names": {
//@      "type": "array"
//@    }

// names
module explicitName 'modules/leaf.bicep' = {
//@    "explicitName": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "[subscription().subscriptionId]",
//@          "resourceGroup": "[resourceGroup().name]"
//@        },
//@        "templateLink": {
//@          "artifactId": "727cd81eada4b9c2567e4a8a87e018f196a8187fc84936c9900821f407f0aa43"
//@        }
//@      }
//@    },
  name: 'explicit'
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], 'explicit')]",
}

module generatedName 'modules/leaf.bicep' = {}
//@    "generatedName": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('generatedName-{0}', uniqueString('generatedName', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "[subscription().subscriptionId]",
//@          "resourceGroup": "[resourceGroup().name]"
//@        },
//@        "templateLink": {
//@          "artifactId": "727cd81eada4b9c2567e4a8a87e018f196a8187fc84936c9900821f407f0aa43"
//@        }
//@      }
//@    },

// nested modules: 'leaf.bicep' is only stored once in the root template's artifacts
module nested 'modules/parent.bicep' = {
//@    "nested": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('nested-{0}', uniqueString('nested', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "[subscription().subscriptionId]",
//@          "resourceGroup": "[resourceGroup().name]"
//@        },
//@        "templateLink": {
//@          "artifactId": "adc451637554c449fd2eb6307c0c78a8fda7db9e046f4703a4e7fc82ee3cc358"
//@        }
//@      },
//@      "dependsOn": [
//@        "explicitName"
//@      ]
//@    },
  params: {
//@        "parameters": {
//@        },
    text: explicitName.outputs.text
//@          "text": {
//@            "value": "[reference('explicitName').outputs.text.value]"
//@          }
  }
}

// conditions, loops and dependencies
module conditional 'modules/leaf.bicep' = if (deployConditional) {
//@    "conditional": {
//@      "condition": "[parameters('deployConditional')]",
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('conditional-{0}', uniqueString('conditional', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "[subscription().subscriptionId]",
//@          "resourceGroup": "[resourceGroup().name]"
//@        },
//@        "templateLink": {
//@          "artifactId": "727cd81eada4b9c2567e4a8a87e018f196a8187fc84936c9900821f407f0aa43"
//@        }
//@      },
//@      "dependsOn": [
//@        "generatedName"
//@      ]
//@    },
  dependsOn: [
    generatedName
  ]
}

module loop 'modules/leaf.bicep' = [for (name, i) in names: {
//@    "loop": {
//@      "copy": {
//@        "name": "loop",
//@        "count": "[length(parameters('names'))]"
//@      },
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('loop-{0}-{1}', copyIndex(), uniqueString('loop', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "[subscription().subscriptionId]",
//@          "resourceGroup": "[resourceGroup().name]"
//@        },
//@        "templateLink": {
//@          "artifactId": "727cd81eada4b9c2567e4a8a87e018f196a8187fc84936c9900821f407f0aa43"
//@        }
//@      }
//@    },
  params: {
//@        "parameters": {
//@        },
    text: '${name}${i}'
//@          "text": {
//@            "value": "[format('{0}{1}', parameters('names')[copyIndex()], copyIndex())]"
//@          }
  }
}]

// scopes
module otherResourceGroup 'modules/leaf.bicep' = {
//@    "otherResourceGroup": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('otherResourceGroup-{0}', uniqueString('otherResourceGroup', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "[subscription().subscriptionId]",
//@          "resourceGroup": "other-rg"
//@        },
//@        "templateLink": {
//@          "artifactId": "727cd81eada4b9c2567e4a8a87e018f196a8187fc84936c9900821f407f0aa43"
//@        }
//@      }
//@    },
  scope: resourceGroup('other-rg')
}

module otherSubscriptionResourceGroup 'modules/leaf.bicep' = {
//@    "otherSubscriptionResourceGroup": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('otherSubscriptionResourceGroup-{0}', uniqueString('otherSubscriptionResourceGroup', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "ee44cd78-68c6-43d9-874e-e684ec8d1191",
//@          "resourceGroup": "other-rg"
//@        },
//@        "templateLink": {
//@          "artifactId": "727cd81eada4b9c2567e4a8a87e018f196a8187fc84936c9900821f407f0aa43"
//@        }
//@      }
//@    },
  scope: resourceGroup('ee44cd78-68c6-43d9-874e-e684ec8d1191', 'other-rg')
}

module subscriptionScope 'modules/subscription.bicep' = {
//@    "subscriptionScope": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('subscriptionScope-{0}', uniqueString('subscriptionScope', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "subscription",
//@          "subscriptionId": "[subscription().subscriptionId]"
//@        },
//@        "templateLink": {
//@          "artifactId": "54ce39d4bf5c020fcc803aaa8a5551f3c9d4222f2f4a8af970385b601a8b0fd9"
//@        }
//@      }
//@    },
  scope: subscription()
}

module tenantScope 'modules/tenant.bicep' = {
//@    "tenantScope": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('tenantScope-{0}', uniqueString('tenantScope', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "tenant"
//@        },
//@        "templateLink": {
//@          "artifactId": "3905aff65c9571811e05d80774adfdfeb1ff41974da72d6726f2973116c3065b"
//@        }
//@      }
//@    },
  scope: tenant()
}

// published modules: compiled from 'modules/parent.bicep' with the feature disabled and enabled
module publishedWithFeatureDisabled 'modules/publishedWithFeatureDisabled.json' = {}
//@    "publishedWithFeatureDisabled": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('publishedWithFeatureDisabled-{0}', uniqueString('publishedWithFeatureDisabled', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "[subscription().subscriptionId]",
//@          "resourceGroup": "[resourceGroup().name]"
//@        },
//@        "templateLink": {
//@          "artifactId": "c1ec9913e0e9cfbede92f6bd15a8aae478bfad662014ae54c29f9633a946cf91"
//@        }
//@      }
//@    },

module publishedWithFeatureEnabled 'modules/publishedWithFeatureEnabled.json' = {}
//@    "publishedWithFeatureEnabled": {
//@      "type": "Microsoft.Resources/deployments/modules",
//@      "apiVersion": "2026-10-05-preview",
//@      "name": "[format('{0}/{1}', split(deployment().name, '/')[0], format('publishedWithFeatureEnabled-{0}', uniqueString('publishedWithFeatureEnabled', deployment().name)))]",
//@      "properties": {
//@        "resourceScope": {
//@          "scopeType": "resourceGroup",
//@          "subscriptionId": "[subscription().subscriptionId]",
//@          "resourceGroup": "[resourceGroup().name]"
//@        },
//@        "templateLink": {
//@          "artifactId": "65809f5f270b33a99dd4e85c25a62dfd73dce8bc39eb3e10678efcc17f6d6fbe"
//@        }
//@      }
//@    }

output nestedText string = nested.outputs.text
//@    "nestedText": {
//@      "type": "string",
//@      "value": "[reference('nested').outputs.text.value]"
//@    },
output loopText string = loop[0].outputs.text
//@    "loopText": {
//@      "type": "string",
//@      "value": "[reference(format('loop[{0}]', 0)).outputs.text.value]"
//@    },

@secure()
//@      "type": "securestring",
output secret string = explicitName.outputs.secret
//@    "secret": {
//@      "value": "[listOutputsWithSecureValues('explicitName', '2026-10-05-preview').secret]"
//@    }


param text string = 'default'

module leaf 'leaf.bicep' = {
  params: {
    text: text
  }
}

output text string = leaf.outputs.text

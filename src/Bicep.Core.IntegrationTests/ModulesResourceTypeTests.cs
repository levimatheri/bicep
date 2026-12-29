// Copyright (c) Microsoft Corporation.
// Licensed under the MIT License.

using Bicep.Core.Diagnostics;
using Bicep.Core.UnitTests;
using Bicep.Core.UnitTests.Assertions;
using Bicep.Core.UnitTests.Utils;
using Bicep.Testing;
using Bicep.Testing.Extensions;
using FluentAssertions;
using Microsoft.VisualStudio.TestTools.UnitTesting;
using Microsoft.WindowsAzure.ResourceStack.Common.Json;
using Newtonsoft.Json.Linq;

namespace Bicep.Core.IntegrationTests
{
    [TestClass]
    public class ModulesResourceTypeTests
    {
        private static ServiceBuilder FlagOn => new ServiceBuilder().WithFeatureOverrides(new(ModulesResourceTypeEnabled: true));

        private static ServiceBuilder FlagOff => new ServiceBuilder().WithFeatureOverrides(new());

        private static JObject Compile(ServiceBuilder services, params (string fileName, string fileContents)[] files)
        {
            var result = CompilationHelper.Compile(services, files);
            result.ExcludingLinterDiagnostics().Should().NotHaveAnyDiagnostics();

            return result.Compilation.Emitter.Template().Template!.FromJson<JObject>();
        }

        [TestMethod]
        public void Modules_at_every_level_link_to_deduplicated_root_artifacts()
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", """
                    module outer 'outer.bicep' = {
                      name: 'outer'
                      params: { p: 'v' }
                    }

                    module leaf 'leaf.bicep' = {
                      name: 'leaf'
                    }

                    output o string = outer.outputs.o
                    """),
                ("outer.bicep", """
                    param p string

                    module inner 'leaf.bicep' = {
                      name: 'inner'
                    }

                    output o string = p
                    """),
                ("leaf.bicep", ""));

            // Artifact IDs are the SHA-256 hashes of the artifacts' minified content.
            const string leafId = "f598304bf55d9b5781068e6201387e5d7fdc15f7103c8dfcd6f1f36a3326bfa9";
            const string outerId = "5f29d30d53917c0fe907f09d7a0d7bba979b9592f034ff5cdaf846ddf8142cd0";

            const string experimentalWarning = "This template uses ARM features that are experimental. Experimental features should be enabled for testing purposes only, as there are no guarantees about the quality or stability of these features. Do not enable these settings for any production usage, or your production environment may be subject to breaking.";

            template.ToString().Should().DeepEqualJson($$"""
            {
              "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
              "languageVersion": "2.1-experimental",
              "contentVersion": "1.0.0.0",
              "metadata": {
                "_EXPERIMENTAL_WARNING": "{{experimentalWarning}}",
                "_EXPERIMENTAL_FEATURES_ENABLED": ["Enable modules resource type"],
                "_generator": { "name": "bicep", "version": "dev", "templateHash": "2109333889735382533" }
              },
              "resources": {
                "outer": {
                  "type": "Microsoft.Resources/deployments/modules",
                  "apiVersion": "2026-10-05-preview",
                  "name": "[format('{0}/{1}', split(deployment().name, '/')[0], 'outer')]",
                  "properties": {
                    "resourceScope": { "scopeType": "resourceGroup", "subscriptionId": "[subscription().subscriptionId]", "resourceGroup": "[resourceGroup().name]" },
                    "parameters": { "p": { "value": "v" } },
                    "templateLink": { "artifactId": "{{outerId}}" }
                  }
                },
                "leaf": {
                  "type": "Microsoft.Resources/deployments/modules",
                  "apiVersion": "2026-10-05-preview",
                  "name": "[format('{0}/{1}', split(deployment().name, '/')[0], 'leaf')]",
                  "properties": {
                    "resourceScope": { "scopeType": "resourceGroup", "subscriptionId": "[subscription().subscriptionId]", "resourceGroup": "[resourceGroup().name]" },
                    "templateLink": { "artifactId": "{{leafId}}" }
                  }
                }
              },
              "outputs": {
                "o": { "type": "string", "value": "[reference('outer').outputs.o.value]" }
              },
              "artifacts": {
                "{{leafId}}": {
                  "value": {
                    "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
                    "languageVersion": "2.1-experimental",
                    "contentVersion": "1.0.0.0",
                    "metadata": {
                      "_EXPERIMENTAL_WARNING": "{{experimentalWarning}}",
                      "_EXPERIMENTAL_FEATURES_ENABLED": ["Enable modules resource type"],
                      "_generator": { "name": "bicep", "version": "dev", "templateHash": "12116482876536332082" }
                    },
                    "resources": {}
                  }
                },
                "{{outerId}}": {
                  "value": {
                    "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
                    "languageVersion": "2.1-experimental",
                    "contentVersion": "1.0.0.0",
                    "metadata": {
                      "_EXPERIMENTAL_WARNING": "{{experimentalWarning}}",
                      "_EXPERIMENTAL_FEATURES_ENABLED": ["Enable modules resource type"],
                      "_generator": { "name": "bicep", "version": "dev", "templateHash": "5451641967324260779" }
                    },
                    "parameters": { "p": { "type": "string" } },
                    "resources": {
                      "inner": {
                        "type": "Microsoft.Resources/deployments/modules",
                        "apiVersion": "2026-10-05-preview",
                        "name": "[format('{0}/{1}', split(deployment().name, '/')[0], 'inner')]",
                        "properties": {
                          "resourceScope": { "scopeType": "resourceGroup", "subscriptionId": "[subscription().subscriptionId]", "resourceGroup": "[resourceGroup().name]" },
                          "templateLink": { "artifactId": "{{leafId}}" }
                        }
                      }
                    },
                    "outputs": { "o": { "type": "string", "value": "[parameters('p')]" } }
                  }
                }
              }
            }
            """);
        }

        [TestMethod]
        public void Resource_group_scopes()
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", """
                    module current 'mod.bicep' = {}

                    module otherGroup 'mod.bicep' = {
                      scope: resourceGroup('rg')
                    }

                    module otherSubscription 'mod.bicep' = {
                      scope: resourceGroup('sub', 'rg')
                    }
                    """),
                ("mod.bicep", "targetScope = 'resourceGroup'"));

            var resources = template["resources"]!;
            resources["current"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "resourceGroup",
              "subscriptionId": "[subscription().subscriptionId]",
              "resourceGroup": "[resourceGroup().name]"
            }
            """);

            resources["otherGroup"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "resourceGroup",
              "subscriptionId": "[subscription().subscriptionId]",
              "resourceGroup": "rg"
            }
            """);

            resources["otherSubscription"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "resourceGroup",
              "subscriptionId": "sub",
              "resourceGroup": "rg"
            }
            """);
        }

        [TestMethod]
        public void Subscription_scopes()
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", """
                    targetScope = 'subscription'

                    module current 'mod.bicep' = {}

                    module other 'mod.bicep' = {
                      scope: subscription('sub')
                    }
                    """),
                ("mod.bicep", "targetScope = 'subscription'"));

            var resources = template["resources"]!;
            resources["current"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "subscription",
              "subscriptionId": "[subscription().subscriptionId]"
            }
            """);

            resources["other"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "subscription",
              "subscriptionId": "sub"
            }
            """);
        }

        [TestMethod]
        public void Management_group_scopes()
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", """
                    targetScope = 'managementGroup'

                    resource existingGroup 'Microsoft.Management/managementGroups@2023-04-01' existing = {
                      scope: tenant()
                      name: 'existing-mg'
                    }

                    module current 'mod.bicep' = {}

                    module other 'mod.bicep' = {
                      scope: managementGroup('mg')
                    }

                    module viaExisting 'mod.bicep' = {
                      scope: existingGroup
                    }
                    """),
                ("mod.bicep", "targetScope = 'managementGroup'"));

            var resources = template["resources"]!;
            resources["current"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "managementGroup",
              "managementGroupId": "[managementGroup().name]"
            }
            """);

            resources["other"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "managementGroup",
              "managementGroupId": "mg"
            }
            """);

            resources["viaExisting"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "managementGroup",
              "managementGroupId": "existing-mg"
            }
            """);
        }

        [TestMethod]
        public void Tenant_scopes()
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", """
                    targetScope = 'tenant'

                    module current 'mod.bicep' = {}

                    module explicit 'mod.bicep' = {
                      scope: tenant()
                    }
                    """),
                ("mod.bicep", "targetScope = 'tenant'"));

            var resources = template["resources"]!;
            resources["current"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "tenant"
            }
            """);

            resources["explicit"]!["properties"]!["resourceScope"]!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "tenant"
            }
            """);
        }

        [TestMethod]
        public void Loops_can_vary_only_the_scope_when_the_name_is_generated()
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", """
                    targetScope = 'subscription'

                    param names array

                    resource rgs 'Microsoft.Resources/resourceGroups@2022-09-01' existing = [for n in names: {
                      name: n
                    }]

                    module mods 'mod.bicep' = [for (n, i) in names: {
                      scope: rgs[i]
                    }]
                    """),
                ("mod.bicep", ""));

            var module = template["resources"]!["mods"]!;
            module["copy"]!.ToString().Should().DeepEqualJson("""{ "name": "mods", "count": "[length(parameters('names'))]" }""");
            module["name"]!.ToString().Should().Be("[format('{0}/{1}', split(deployment().name, '/')[0], format('mods-{0}-{1}', copyIndex(), uniqueString('mods', deployment().name)))]");
            module.SelectToken("properties.resourceScope")!.ToString().Should().DeepEqualJson("""
            {
              "scopeType": "resourceGroup",
              "subscriptionId": "[subscription().subscriptionId]",
              "resourceGroup": "[parameters('names')[copyIndex()]]"
            }
            """);
        }

        [TestMethod]
        public void Conditions_and_dependencies_are_emitted()
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", """
                    param deploy bool

                    module first 'mod.bicep' = if (deploy) {}

                    module second 'mod.bicep' = {
                      dependsOn: [first]
                    }
                    """),
                ("mod.bicep", ""));

            template["resources"]!["first"]!["condition"]!.ToString().Should().Be("[parameters('deploy')]");
            template["resources"]!["second"]!["dependsOn"]!.Values<string>().Should().Equal("first");
        }

        [TestMethod]
        public async Task Template_specs_are_linked_by_id_without_artifacts()
        {
            const string templateSpecId = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/test-rg/providers/Microsoft.Resources/templateSpecs/test-ts/versions/v1";

            var artifactManager = new TestExternalArtifactManager();
            artifactManager.UpsertTemplateSpec(templateSpecId, $$"""
            {
              "id": "{{templateSpecId}}",
              "properties": {
                "mainTemplate": {
                  "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
                  "contentVersion": "1.0.0.0",
                  "resources": []
                }
              }
            }
            """);

            var result = await TestCompiler.ForMockFileSystemCompilation()
                .ConfigureServices(services => services.AddExternalArtifactManager(artifactManager))
                .Compile(
                    ("bicepconfig.json", """{ "experimentalFeaturesEnabled": { "modulesResourceType": true } }"""),
                    ("main.bicep", "module mod 'ts:00000000-0000-0000-0000-000000000000/test-rg/test-ts:v1' = {}"));

            var template = result.Compilation.Emitter.Template().Template!.FromJson<JObject>();
            template["artifacts"].Should().BeNull();
            template.SelectToken("resources.mod.type")!.ToString().Should().Be("Microsoft.Resources/deployments/modules");
            template.SelectToken("resources.mod.properties.templateLink")!.ToString().Should().DeepEqualJson($$"""{ "id": "{{templateSpecId}}" }""");
        }

        [TestMethod]
        public void Module_names_must_be_unique_regardless_of_scope()
        {
            var result = CompilationHelper.Compile(
                FlagOn,
                ("main.bicep", """
                    param rgs array

                    module a 'mod.bicep' = {
                      name: 'same'
                      scope: resourceGroup('a')
                    }

                    module b 'mod.bicep' = {
                      name: 'same'
                      scope: resourceGroup('b')
                    }

                    module loop 'mod.bicep' = [for rg in rgs: {
                      name: 'loop'
                      scope: resourceGroup(rg)
                    }]
                    """),
                ("mod.bicep", ""));

            result.ExcludingLinterDiagnostics().Should().HaveDiagnostics([
                ("BCP122", DiagnosticLevel.Error, "Modules: \"a\", \"b\" are defined with this same name in a file. Module names must be unique regardless of scope."),
                ("BCP122", DiagnosticLevel.Error, "Modules: \"a\", \"b\" are defined with this same name in a file. Module names must be unique regardless of scope."),
                ("BCP179", DiagnosticLevel.Warning, "Unique resource or deployment name is required when looping. The loop item variable \"rg\" must be referenced in at least one of the value expressions of the following properties: \"name\""),
            ]);
        }

        [TestMethod]
        public void Deployment_function_returns_only_name_and_location()
        {
            var result = CompilationHelper.Compile(
                FlagOn,
                ("main.bicep", """
                    targetScope = 'subscription'

                    output name string = deployment().name
                    output location string = deployment().location
                    output invalid object = deployment().properties
                    """));

            result.Should().HaveDiagnostics([
                ("BCP053", DiagnosticLevel.Error, "The type \"deployment\" does not contain property \"properties\". Available properties include \"location\", \"name\"."),
            ]);
        }

        [TestMethod]
        public void Local_deploy_is_not_supported()
        {
            var result = CompilationHelper.Compile(
                new ServiceBuilder().WithFeatureOverrides(new(ModulesResourceTypeEnabled: true, LocalDeployEnabled: true)),
                ("main.bicep", """
                    targetScope = 'local'

                    module mod 'mod.bicep' = {
                      name: 'mod'
                      scope: resourceGroup('00000000-0000-0000-0000-000000000000', 'rg')
                    }
                    """),
                ("mod.bicep", ""));

            result.ExcludingLinterDiagnostics().Should().HaveDiagnostics([
                ("BCP478", DiagnosticLevel.Error, "Module \"mod\" can't be used with local deploy while the \"modulesResourceType\" experimental feature is enabled. Disable the feature in the Bicep configuration for this file."),
            ]);
        }

        // Published modules are referenced as compiled JSON. The one used below contains another module.
        private const string PublishedModule = "module leaf 'leaf.bicep' = {}";

        // The date verifies that loading a published module doesn't change its content, which would change its artifact IDs.
        private const string Leaf = "output createdOn string = '2020-01-01T10:00:00.000+02:00'";

        [TestMethod]
        public void Flag_on_referencing_module_published_with_flag_off()
        {
            var published = Compile(FlagOff, ("main.bicep", PublishedModule), ("leaf.bicep", Leaf));

            var template = Compile(
                FlagOn,
                ("main.bicep", "module mod 'published.json' = {}"),
                ("published.json", published.ToString()));

            // The published module becomes an artifact, unchanged.
            var mod = template["resources"]!["mod"]!;
            var modId = mod["properties"]!["templateLink"]!["artifactId"]!;

            mod["type"]!.ToString().Should().Be("Microsoft.Resources/deployments/modules");
            template["artifacts"].Should().DeepEqual($$"""
            {
              "{{modId}}": { "value": {{published}} }
            }
            """.FromJson<JObject>());
        }

        [TestMethod]
        public void Flag_on_referencing_module_published_with_flag_on()
        {
            var published = Compile(FlagOn, ("main.bicep", PublishedModule), ("leaf.bicep", Leaf));

            var template = Compile(
                FlagOn,
                ("main.bicep", """
                    module mod 'published.json' = {}
                    module leaf 'leaf.bicep' = {}
                    """),
                ("published.json", published.ToString()),
                ("leaf.bicep", Leaf));

            var modId = template["resources"]!["mod"]!["properties"]!["templateLink"]!["artifactId"]!.ToString();
            var leafId = template["resources"]!["leaf"]!["properties"]!["templateLink"]!["artifactId"]!.ToString();
            var artifacts = (JObject)template["artifacts"]!;

            // The published module's artifacts move to the root, where they're shared with identical local modules.
            artifacts.Properties().Select(x => x.Name).Should().BeEquivalentTo([modId, leafId]);
            artifacts[leafId].Should().DeepEqual(published["artifacts"]![leafId]!);

            // The published module still links to its leaf, but no longer has its own artifacts.
            artifacts[modId]!["value"]!["resources"].Should().DeepEqual(published["resources"]!);
            artifacts[modId]!["value"]!["artifacts"].Should().BeNull();
        }

        [TestMethod]
        public async Task Flag_on_referencing_local_module_with_flag_off()
        {
            var result = await TestCompiler.ForMockFileSystemCompilation().Compile(
                ("bicepconfig.json", """{ "experimentalFeaturesEnabled": { "modulesResourceType": true } }"""),
                ("main.bicep", "module mod 'nested/mod.bicep' = {}"),
                ("nested/bicepconfig.json", """{ "experimentalFeaturesEnabled": { "modulesResourceType": false } }"""),
                ("nested/mod.bicep", "module leaf 'leaf.bicep' = {}"),
                ("nested/leaf.bicep", ""));

            var template = result.Compilation.Emitter.Template().Template!.FromJson<JObject>();
            var modId = template["resources"]!["mod"]!["properties"]!["templateLink"]!["artifactId"]!.ToString();
            var artifacts = (JObject)template["artifacts"]!;

            // The local module is the only artifact. Its own module is a classic deployment, which can't link to the root's artifacts.
            artifacts.Properties().Select(x => x.Name).Should().Equal(modId);
            var leaf = artifacts[modId]!["value"]!["resources"]!["leaf"]!;

            leaf["type"]!.ToString().Should().Be("Microsoft.Resources/deployments");
            leaf["properties"]!["template"].Should().NotBeNull();
            leaf["properties"]!["templateLink"].Should().BeNull();
        }

        [TestMethod]
        public void Artifact_ids_of_published_modules_are_preserved()
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", "module mod 'published.json' = {}"),
                ("published.json", """
                    {
                      "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
                      "contentVersion": "1.0.0.0",
                      "resources": [],
                      "artifacts": {
                        "customId": { "value": { "contentVersion": "1.0.0.0" } }
                      }
                    }
                    """));

            template["artifacts"]!["customId"]!["value"]!["contentVersion"]!.ToString().Should().Be("1.0.0.0");
        }

        [TestMethod]
        public void Flag_off_referencing_module_published_with_flag_on()
        {
            var published = Compile(FlagOn, ("main.bicep", PublishedModule), ("leaf.bicep", Leaf));

            var template = Compile(
                FlagOff,
                ("main.bicep", "module mod 'published.json' = {}"),
                ("published.json", published.ToString()));

            // The published module is embedded in a classic deployment, unchanged, and keeps its own artifacts.
            var mod = template["resources"]!["mod"]!;

            mod["type"]!.ToString().Should().Be("Microsoft.Resources/deployments");
            mod["properties"]!["template"]!.ToString().Should().Be(published.ToString());
            template["artifacts"].Should().BeNull();
        }
    }
}

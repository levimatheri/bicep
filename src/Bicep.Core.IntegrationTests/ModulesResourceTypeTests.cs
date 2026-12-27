// Copyright (c) Microsoft Corporation.
// Licensed under the MIT License.

using Bicep.Core.Diagnostics;
using Bicep.Core.Emit;
using Bicep.Core.IntegrationTests.Extensibility;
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

            // Generator and experimental feature metadata isn't relevant here.
            template.Descendants().OfType<JProperty>().Where(x => x.Name == "metadata").ToList().ForEach(x => x.Remove());

            // Artifact IDs are the SHA-256 hashes of the artifacts' minified content, including metadata.
            const string leafId = "f598304bf55d9b5781068e6201387e5d7fdc15f7103c8dfcd6f1f36a3326bfa9";
            const string outerId = "4d172d98edd91dc9079c6d2f3cd27ccd9bbdf8ea0a98abf3fb478cff44d1c2f6";

            template.ToString().Should().DeepEqualJson($$"""
            {
              "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
              "languageVersion": "2.1-experimental",
              "contentVersion": "1.0.0.0",
              "resources": {
                "outer": {
                  "type": "Microsoft.Resources/deployments/modules",
                  "apiVersion": "2026-10-05-preview",
                  "name": "[format('{0}/{1}', split(deployment().name, '/')[0], 'outer')]",
                  "properties": {
                    "resourceScope": { "id": "[resourceGroup().id]" },
                    "parameters": { "p": { "value": "v" } },
                    "templateLink": { "artifactId": "{{outerId}}" }
                  }
                },
                "leaf": {
                  "type": "Microsoft.Resources/deployments/modules",
                  "apiVersion": "2026-10-05-preview",
                  "name": "[format('{0}/{1}', split(deployment().name, '/')[0], 'leaf')]",
                  "properties": {
                    "resourceScope": { "id": "[resourceGroup().id]" },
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
                    "resources": {}
                  }
                },
                "{{outerId}}": {
                  "value": {
                    "$schema": "https://schema.management.azure.com/schemas/2019-04-01/deploymentTemplate.json#",
                    "languageVersion": "2.1-experimental",
                    "contentVersion": "1.0.0.0",
                    "parameters": { "p": { "type": "string" } },
                    "resources": {
                      "inner": {
                        "type": "Microsoft.Resources/deployments/modules",
                        "apiVersion": "2026-10-05-preview",
                        "name": "[format('{0}/{1}', split(deployment().name, '/')[0], 'inner')]",
                        "properties": {
                          "resourceScope": { "id": "[resourceGroup().id]" },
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
        [DataRow("resourceGroup", "resourceGroup", "", "[resourceGroup().id]")]
        [DataRow("resourceGroup", "resourceGroup", "scope: resourceGroup('rg')", "[format('/subscriptions/{0}/resourceGroups/{1}', subscription().subscriptionId, 'rg')]")]
        [DataRow("resourceGroup", "resourceGroup", "scope: resourceGroup('sub', 'rg')", "[format('/subscriptions/{0}/resourceGroups/{1}', 'sub', 'rg')]")]
        [DataRow("subscription", "subscription", "", "[subscription().id]")]
        [DataRow("subscription", "subscription", "scope: subscription('sub')", "[format('/subscriptions/{0}', 'sub')]")]
        [DataRow("subscription", "tenant", "scope: tenant()", "/")]
        [DataRow("managementGroup", "managementGroup", "", "[managementGroup().id]")]
        [DataRow("managementGroup", "managementGroup", "scope: managementGroup('mg')", "[tenantResourceId('Microsoft.Management/managementGroups', 'mg')]")]
        [DataRow("tenant", "managementGroup", "scope: managementGroup('mg')", "[tenantResourceId('Microsoft.Management/managementGroups', 'mg')]")]
        [DataRow("tenant", "managementGroup", "scope: existingMg", "[tenantResourceId('Microsoft.Management/managementGroups', 'mg')]")]
        public void Module_scope_is_emitted_as_resource_scope_id(string targetScope, string moduleTargetScope, string scopeProperty, string expectedId)
        {
            var template = Compile(
                FlagOn,
                ("main.bicep", $$"""
                    targetScope = '{{targetScope}}'

                    resource existingMg 'Microsoft.Management/managementGroups@2023-04-01' existing = {
                      scope: tenant()
                      name: 'mg'
                    }

                    module mod 'mod.bicep' = {
                      {{scopeProperty}}
                    }
                    """),
                ("mod.bicep", $"targetScope = '{moduleTargetScope}'"));

            template.SelectToken("resources.mod.properties.resourceScope.id")!.ToString().Should().Be(expectedId);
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
            module.SelectToken("properties.resourceScope.id")!.ToString().Should().Be("[format('/subscriptions/{0}/resourceGroups/{1}', subscription().subscriptionId, parameters('names')[copyIndex()])]");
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
        public void Source_map_maps_nested_modules_to_artifacts_entries()
        {
            var result = CompilationHelper.Compile(
                new ServiceBuilder().WithFeatureOverrides(new(ModulesResourceTypeEnabled: true, SourceMappingEnabled: true)),
                ("main.bicep", "module outer 'outer.bicep' = {}"),
                ("outer.bicep", """
                    module inner 'inner.bicep' = {
                      params: {
                        val: 'hello'
                      }
                    }
                    """),
                ("inner.bicep", """
                    param val string
                    output echoed string = val
                    """));

            using var stringWriter = new StringWriter();
            var sourceMap = new TemplateEmitter(result.Compilation.GetEntrypointSemanticModel()).Emit(stringWriter).SourceMap!;

            var jsonLines = stringWriter.ToString().Split(Environment.NewLine);
            var artifactsLine = Array.FindIndex(jsonLines, line => line.Contains("\"artifacts\":"));
            var outerMap = sourceMap.Entries.Single(e => e.FilePath == "outer.bicep").SourceMap;
            var innerMap = sourceMap.Entries.Single(e => e.FilePath == "inner.bicep").SourceMap;

            outerMap.Concat(innerMap).Should().OnlyContain(m => m.TargetLine > artifactsLine);
            outerMap.Where(m => m.SourceLine == 2).Select(m => jsonLines[m.TargetLine]).Should().Contain(line => line.Contains("\"hello\""));
            innerMap.Where(m => m.SourceLine == 1).Select(m => jsonLines[m.TargetLine]).Should().Contain(line => line.Contains("[parameters('val')]"));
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

        [TestMethod]
        public void Published_modules_compile_to_the_same_template_as_their_source()
        {
            // The date verifies that loading published JSON doesn't change its content, which would change its hash.
            const string leaf = "output createdOn string = '2020-01-01T10:00:00.000+02:00'";
            const string middle = "module leaf 'leaf.bicep' = {}";

            var fromSource = Compile(
                FlagOn,
                ("main.bicep", """
                    module outer 'outer.bicep' = {}
                    module leaf 'leaf.bicep' = {}
                    """),
                ("outer.bicep", "module middle 'middle.bicep' = {}"),
                ("middle.bicep", middle),
                ("leaf.bicep", leaf));

            // Compile each level separately, referencing the published output of the level below.
            var publishedMiddle = Compile(FlagOn, ("main.bicep", middle), ("leaf.bicep", leaf));
            var publishedOuter = Compile(FlagOn, ("main.bicep", "module middle 'middle.json' = {}"), ("middle.json", publishedMiddle.ToString()));
            var fromPublished = Compile(
                FlagOn,
                ("main.bicep", """
                    module outer 'outer.json' = {}
                    module leaf 'leaf.bicep' = {}
                    """),
                ("outer.json", publishedOuter.ToString()),
                ("leaf.bicep", leaf));

            ((JObject)fromPublished["artifacts"]!).Count.Should().Be(3);
            fromPublished.ToString().Should().Be(fromSource.ToString());
        }

        [TestMethod]
        [DataRow("mod.bicep")]
        [DataRow("mod.json")]
        public async Task Classic_deployments_keep_the_artifacts_of_their_own_template(string moduleFile)
        {
            const string module = "module leaf 'leaf.bicep' = {}";
            var published = Compile(FlagOn, ("main.bicep", module), ("leaf.bicep", ""));

            // The feature is only enabled for the referenced module.
            var result = await TestCompiler.ForMockFileSystemCompilation().Compile(
                ("main.bicep", $"module mod 'nested/{moduleFile}' = {{}}"),
                ("nested/bicepconfig.json", """{ "experimentalFeaturesEnabled": { "modulesResourceType": true } }"""),
                ("nested/mod.bicep", module),
                ("nested/mod.json", published.ToString()),
                ("nested/leaf.bicep", ""));

            var template = result.Compilation.Emitter.Template().Template!.FromJson<JObject>();
            template["artifacts"].Should().BeNull();
            template.SelectToken("resources.mod.type")!.ToString().Should().Be("Microsoft.Resources/deployments");
            template.SelectToken("resources.mod.properties.template")!.ToString().Should().Be(published.ToString());
        }

        [TestMethod]
        public void Local_deploy_keeps_the_artifacts_of_referenced_modules()
        {
            var published = Compile(FlagOn, ("main.bicep", "module leaf 'leaf.bicep' = {}"), ("leaf.bicep", ""));

            var template = Compile(
                new ServiceBuilder().WithFeatureOverrides(new(LocalDeployEnabled: true)),
                ("main.bicep", """
                    targetScope = 'local'

                    module mod 'mod.json' = {
                      name: 'mod'
                      scope: resourceGroup('00000000-0000-0000-0000-000000000000', 'rg')
                    }
                    """),
                ("mod.json", published.ToString()));

            var artifacts = (JObject)template.SelectToken("resources.mod.properties.template.artifacts")!;
            artifacts.Properties().Select(x => x.Name).Should().Equal(((JObject)published["artifacts"]!).Properties().Select(x => x.Name));
        }

        [TestMethod]
        public void Classic_deployments_inside_a_published_module_are_not_modified()
        {
            var deploymentModule = Compile(FlagOn, ("main.bicep", "module leaf 'leaf.bicep' = {}"), ("leaf.bicep", ""));
            var classic = Compile(FlagOff, ("main.bicep", "module nested 'nested.json' = {}"), ("nested.json", deploymentModule.ToString()));

            var template = Compile(FlagOn, ("main.bicep", "module mod 'mod.json' = {}"), ("mod.json", classic.ToString()));

            var artifact = ((JObject)template["artifacts"]!).PropertyValues().Should().ContainSingle().Subject;
            artifact["value"]!.ToString().Should().Be(classic.ToString());
        }
    }
}

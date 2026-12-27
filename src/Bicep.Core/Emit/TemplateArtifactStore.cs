// Copyright (c) Microsoft Corporation.
// Licensed under the MIT License.

using System.Security.Cryptography;
using System.Text;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

namespace Bicep.Core.Emit
{
    /// <summary>
    /// A content-addressed store of nested module templates shared across all levels of a compilation.
    /// Each template body is stored once, under the SHA-256 hash of its content, and referenced via <c>templateLink.artifactId</c>.
    /// Because IDs depend only on content, artifacts from separately compiled templates can be merged without rewriting any links.
    /// </summary>
    public sealed class TemplateArtifactStore
    {
        public const string ArtifactsPropertyName = "artifacts";

        public sealed record ArtifactEntry(
            string Id,
            JToken Content,
            PositionTrackingJsonTextWriter? TrackingJsonWriter);

        private readonly Dictionary<string, ArtifactEntry> entriesById = new(StringComparer.Ordinal);
        private readonly List<ArtifactEntry> entries = [];

        public string Add(JToken content, PositionTrackingJsonTextWriter? trackingJsonWriter = null)
        {
            var id = ComputeArtifactId(content);
            var entry = new ArtifactEntry(id, content, trackingJsonWriter);

            if (entriesById.TryAdd(id, entry))
            {
                entries.Add(entry);
            }

            return id;
        }

        /// <summary>
        /// Adds a compiled ARM template, moving any artifacts it declares into this store because ARM only looks them up in the root template.
        /// </summary>
        public string AddCompiledTemplate(JObject template)
        {
            if (template[ArtifactsPropertyName] is not JObject artifacts)
            {
                return Add(template);
            }

            // Artifact IDs are content hashes, so the template's existing links stay valid.
            foreach (var content in artifacts.SelectTokens("*.value"))
            {
                Add(content);
            }

            // The source file's template object is shared, so it must not be modified.
            var body = (JObject)template.DeepClone();
            body.Remove(ArtifactsPropertyName);

            return Add(body);
        }

        /// <summary>
        /// Computes the ID of an artifact: 64 lowercase hexadecimal characters, which is the maximum length ARM allows.
        /// </summary>
        private static string ComputeArtifactId(JToken content)
        {
            // Serialize without indentation so that the ID doesn't depend on formatting or platform line endings.
            var serialized = content.ToString(Formatting.None);

            return Convert.ToHexStringLower(SHA256.HashData(Encoding.UTF8.GetBytes(serialized)));
        }

        public bool IsEmpty => entries.Count == 0;

        public IReadOnlyList<ArtifactEntry> Entries => entries;
    }
}

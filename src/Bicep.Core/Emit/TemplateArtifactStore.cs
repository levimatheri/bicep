// Copyright (c) Microsoft Corporation.
// Licensed under the MIT License.

using System.Security.Cryptography;
using System.Text;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

namespace Bicep.Core.Emit
{
    /// <summary>
    /// A store of nested module templates shared across all levels of a compilation, referenced via <c>templateLink.artifactId</c>.
    /// Templates are identified by the SHA-256 hash of their content, so identical templates are only stored once.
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
            AddEntry(new(id, content, trackingJsonWriter));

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

            // Keep the existing IDs because the template links to them.
            foreach (var (id, artifact) in artifacts)
            {
                if ((artifact as JObject)?["value"] is { } content)
                {
                    AddEntry(new(id, content, TrackingJsonWriter: null));
                }
            }

            var body = (JObject)template.DeepClone();
            body.Remove(ArtifactsPropertyName);

            return Add(body);
        }

        private void AddEntry(ArtifactEntry entry)
        {
            if (entriesById.TryAdd(entry.Id, entry))
            {
                entries.Add(entry);
            }
        }

        /// <summary>
        /// Computes the ID of an artifact as the SHA256 hash of its content.
        /// </summary>
        private static string ComputeArtifactId(JToken content)
        {
            var serialized = content.ToString(Formatting.None);

            return Convert.ToHexStringLower(SHA256.HashData(Encoding.UTF8.GetBytes(serialized)));
        }

        public bool IsEmpty => entries.Count == 0;

        public IReadOnlyList<ArtifactEntry> Entries => entries;
    }
}

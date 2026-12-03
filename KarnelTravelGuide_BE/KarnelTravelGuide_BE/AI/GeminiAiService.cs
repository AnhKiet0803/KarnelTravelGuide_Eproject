using System.Diagnostics;
using System.Text.Json.Nodes;
using Google.GenAI;
using Microsoft.Extensions.Options;
using KarnelTravelGuide_BE.Options;
using GenAI = Google.GenAI.Types;

namespace KarnelTravelGuide_BE.AI
{
    public sealed class GeminiAiService : IAiService
    {
        private readonly GeminiAiOptions _opt;
        private readonly ILogger<GeminiAiService> _logger;
        private readonly Client? _client;

        public GeminiAiService(IOptions<GeminiAiOptions> opt, ILogger<GeminiAiService> logger)
        {
            _opt = opt.Value;
            _logger = logger;

            if (!string.IsNullOrWhiteSpace(_opt.ApiKey))
            {
                _client = new Client(apiKey: _opt.ApiKey.Trim());
            }
        }

        public string ModelName => _opt.Model;
        public bool IsConfigured => _client is not null && !string.IsNullOrWhiteSpace(_opt.ApiKey);

        public async Task<AiResult> GenerateAsync(AiRequest req, CancellationToken ct = default)
        {
            if (_client is null || string.IsNullOrWhiteSpace(_opt.ApiKey))
            {
                throw new AiServiceException("Gemini API key is not configured in user-secrets (Gemini:ApiKey).", 401);
            }

            var sw = Stopwatch.StartNew();
            var config = new GenAI.GenerateContentConfig
            {
                Temperature = req.Temperature,
                MaxOutputTokens = req.MaxOutputTokens,
                SystemInstruction = new GenAI.Content
                {
                    Parts = new List<GenAI.Part> { new GenAI.Part { Text = req.SystemInstruction } }
                }
            };

            if (!string.IsNullOrWhiteSpace(req.JsonSchema))
            {
                config.ResponseMimeType = "application/json";
                config.ResponseJsonSchema = JsonNode.Parse(req.JsonSchema);
            }

            try
            {
                var res = await _client.Models.GenerateContentAsync(
                    model: _opt.Model,
                    contents: req.UserPrompt,
                    config: config,
                    cancellationToken: ct
                );

                var parts = res.Candidates?.FirstOrDefault()?.Content?.Parts;
                var text = parts is null
                    ? string.Empty
                    : string.Concat(parts.Where(p => p.Text != null).Select(p => p.Text));

                var usage = res.UsageMetadata;

                _logger.LogInformation(
                    "Gemini AI call succeeded. Model={Model} LatencyMs={Ms} InTokens={In} OutTokens={Out}",
                    _opt.Model,
                    sw.ElapsedMilliseconds,
                    usage?.PromptTokenCount,
                    usage?.CandidatesTokenCount
                );

                if (string.IsNullOrWhiteSpace(text))
                {
                    throw new AiServiceException("Gemini returned an empty response.");
                }

                return new AiResult(
                    text,
                    _opt.Model,
                    sw.ElapsedMilliseconds,
                    usage?.PromptTokenCount,
                    usage?.CandidatesTokenCount
                );
            }
            catch (AiServiceException)
            {
                throw;
            }
            catch (Exception ex)
            {
                _logger.LogWarning(ex, "Gemini AI call failed after {Ms}ms", sw.ElapsedMilliseconds);
                throw new AiServiceException($"Gemini AI error: {ex.Message}", 502, ex);
            }
        }
    }
}

namespace KarnelTravelGuide_BE.AI
{
    public sealed record AiRequest(
        string SystemInstruction,
        string UserPrompt,
        string? JsonSchema = null,
        double Temperature = 0.4,
        int MaxOutputTokens = 2048
    );

    public sealed record AiResult(
        string Text,
        string Model,
        long LatencyMs,
        int? InputTokens,
        int? OutputTokens
    );

    public sealed class AiServiceException(string message, int? statusCode = null, Exception? inner = null)
        : Exception(message, inner)
    {
        public int? StatusCode { get; } = statusCode;
    }

    public interface IAiService
    {
        string ModelName { get; }
        bool IsConfigured { get; }
        Task<AiResult> GenerateAsync(AiRequest request, CancellationToken ct = default);
    }
}

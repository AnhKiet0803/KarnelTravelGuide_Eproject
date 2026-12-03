using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.Assistant;

public record AiAssistantRequest(
    [Required, MinLength(2), MaxLength(500)] string Message);

public record AiToolStep(
    string Function,
    IReadOnlyDictionary<string, object?> Args);

public record AiAssistantResponse(
    string Answer,
    IReadOnlyList<AiToolStep> Steps,
    bool IsError = false);

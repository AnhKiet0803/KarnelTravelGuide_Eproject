using System.ComponentModel.DataAnnotations;

namespace KarnelTravelGuide_BE.Options
{
    public sealed class GeminiAiOptions
    {
        public const string SectionName = "Gemini";

        [Required]
        public string Model { get; set; } = "gemini-3.5-flash-lite";

        [Range(3, 120)]
        public int TimeoutSeconds { get; set; } = 30;

        public string ApiKey { get; set; } = string.Empty;
    }
}

using KarnelTravelGuide_BE.Assistant;
using KarnelTravelGuide_BE.Extensions;
using Microsoft.AspNetCore.Mvc;

namespace KarnelTravelGuide_BE.Controllers;

[ApiController]
[Route("api/assistant")]
public sealed class AiAssistantController(AiKarnelAssistantService assistant) : ControllerBase
{
    [HttpPost("ask")]
    public async Task<ActionResult<AiAssistantResponse>> Ask(
        [FromBody] AiAssistantRequest req,
        CancellationToken ct)
    {
        var customerId = User.GetCustomerId();
        var result = await assistant.AskAsync(req.Message, customerId, ct);
        return Ok(result);
    }
}

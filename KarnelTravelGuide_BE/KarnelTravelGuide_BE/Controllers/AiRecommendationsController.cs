using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Extensions;
using KarnelTravelGuide_BE.Recommendations;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/recommendations")]
    public sealed class AiRecommendationsController : ControllerBase
    {
        private readonly AiRecommendationService _service;
        private readonly AiTravelSearchAssistant _searchAssistant;
        private readonly KarnelTravelGuideDbContext _db;
        private readonly IWebHostEnvironment _env;

        public AiRecommendationsController(
            AiRecommendationService service,
            AiTravelSearchAssistant searchAssistant,
            KarnelTravelGuideDbContext db,
            IWebHostEnvironment env)
        {
            _service = service;
            _searchAssistant = searchAssistant;
            _db = db;
            _env = env;
        }

        [HttpPost]
        public async Task<ActionResult<RecommendationResponse>> Get(
            [FromBody] RecommendationRequest? req,
            [FromHeader(Name = "X-Demo-CustomerId")] int? demoCustomerId,
            CancellationToken ct)
        {
            req ??= new RecommendationRequest();
            var customerId = User.GetCustomerId();
            if (customerId is null && _env.IsDevelopment())
            {
                customerId = demoCustomerId;
            }

            var result = await _service.GetAsync(customerId, req.RecentlyViewed, req.Count, ct);
            return Ok(result);
        }

        [HttpPost("view")]
        public async Task<IActionResult> TrackView([FromBody] TrackViewRequest req, CancellationToken ct)
        {
            var customerId = User.GetCustomerId();
            if (customerId is null || req.ItemId <= 0)
            {
                return NoContent();
            }

            try
            {
                _db.UserExperienceViews.Add(new UserExperienceView
                {
                    UserId = customerId.Value,
                    ItemType = (req.ItemType ?? "TOUR").Trim().ToUpperInvariant(),
                    ItemId = req.ItemId,
                    ViewedAt = DateTime.Now
                });
                await _db.SaveChangesAsync(ct);
            }
            catch
            {
                // Non-critical telemetry; never fail the user request
            }

            return NoContent();
        }

        [HttpPost("search")]
        public async Task<IActionResult> NaturalSearch([FromBody] AiSearchRequest req, CancellationToken ct)
        {
            var (filter, items, source) = await _searchAssistant.SearchAsync(req.Query, ct);
            return Ok(new
            {
                isSuccess = true,
                data = new
                {
                    filter,
                    items,
                    source
                }
            });
        }
    }
}

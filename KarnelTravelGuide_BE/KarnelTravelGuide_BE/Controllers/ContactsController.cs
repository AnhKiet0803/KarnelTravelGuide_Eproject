using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Contact;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ContactsController : ControllerBase
    {
        private readonly IContactService _contactService;

        public ContactsController(IContactService contactService)
        {
            _contactService = contactService;
        }

        [HttpPost]
        [AllowAnonymous]
        public async Task<ActionResult<ApiResult<ContactDto>>> Create([FromBody] CreateContactRequest request)
        {
            var result = await _contactService.CreateContactAsync(request);
            return Ok(result);
        }

        [HttpGet]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<List<ContactDto>>>> GetAll()
        {
            var result = await _contactService.GetAllContactsAsync();
            return Ok(result);
        }

        [HttpPost("{id}/respond")]
        [Authorize(Roles = "Admin")]
        public async Task<ActionResult<ApiResult<bool>>> Respond(int id, [FromBody] RespondContactRequest request)
        {
            var result = await _contactService.RespondContactAsync(id, request);
            if (!result.IsSuccess)
            {
                return NotFound(result);
            }
            return Ok(result);
        }
    }
}

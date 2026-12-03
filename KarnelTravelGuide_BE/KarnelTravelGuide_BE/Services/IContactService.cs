using KarnelTravelGuide_BE.DTOs.Contact;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IContactService
    {
        Task<ApiResult<ContactDto>> CreateContactAsync(CreateContactRequest request);
        Task<ApiResult<List<ContactDto>>> GetAllContactsAsync();
        Task<ApiResult<bool>> RespondContactAsync(int contactId, RespondContactRequest request);
    }
}

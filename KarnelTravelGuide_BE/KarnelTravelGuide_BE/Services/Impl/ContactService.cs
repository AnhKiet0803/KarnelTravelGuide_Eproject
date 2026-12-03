using AutoMapper;
using KarnelTravelGuide_BE.DTOs.Contact;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Repositories;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class ContactService : IContactService
    {
        private readonly IContactRepository _contactRepository;
        private readonly IEmailService _emailService;
        private readonly IMapper _mapper;

        public ContactService(
            IContactRepository contactRepository,
            IEmailService emailService,
            IMapper mapper)
        {
            _contactRepository = contactRepository;
            _emailService = emailService;
            _mapper = mapper;
        }

        public async Task<ApiResult<ContactDto>> CreateContactAsync(CreateContactRequest request)
        {
            var entity = _mapper.Map<Contact>(request);
            entity.IsResponded = false;
            entity.CreatedAt = DateTime.UtcNow;

            await _contactRepository.AddAsync(entity);
            await _contactRepository.SaveChangesAsync();

            return ApiResult<ContactDto>.Success(_mapper.Map<ContactDto>(entity), "Contact inquiry submitted successfully. We will respond as soon as possible!");
        }

        public async Task<ApiResult<List<ContactDto>>> GetAllContactsAsync()
        {
            var list = await _contactRepository.GetAllAsync();
            return ApiResult<List<ContactDto>>.Success(_mapper.Map<List<ContactDto>>(list));
        }

        public async Task<ApiResult<bool>> RespondContactAsync(int contactId, RespondContactRequest request)
        {
            var contact = await _contactRepository.GetByIdAsync(contactId);
            if (contact == null)
            {
                return ApiResult<bool>.Failure("CONTACT_NOT_FOUND", "Contact inquiry not found.");
            }

            contact.IsResponded = true;
            _contactRepository.Update(contact);
            await _contactRepository.SaveChangesAsync();

            // Send response email
            try
            {
                await _emailService.SendEmailAsync(
                    contact.Email,
                    $"[Karnel Travel] Response to your inquiry: {contact.Subject}",
                    $"<p>Hello <b>{contact.FullName}</b>,</p><p>{request.ResponseMessage}</p><p>Best regards,<br/>Karnel Travel Guide Team</p>"
                );
            }
            catch
            {
                // logged in email service
            }

            return ApiResult<bool>.Success(true, "Responded to the contact inquiry and sent an email to the customer.");
        }
    }
}
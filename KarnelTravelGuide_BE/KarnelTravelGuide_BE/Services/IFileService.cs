using KarnelTravelGuide_BE.DTOs.Files;
using KarnelTravelGuide_BE.Models;

namespace KarnelTravelGuide_BE.Services
{
    public interface IFileService
    {
        Task<ApiResult<FileUploadResponse>> UploadAsync(IFormFile file, string folder);
        Task<Stream> DownloadAsync(string storedFileName, string folder);
    }
}

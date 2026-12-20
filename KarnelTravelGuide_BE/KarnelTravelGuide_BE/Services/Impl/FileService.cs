using KarnelTravelGuide_BE.DTOs.Files;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Storages;

namespace KarnelTravelGuide_BE.Services.Impl
{
    public class FileService : IFileService
    {
        private readonly IConfiguration _configuration;
        private readonly IFileStorageProvider _fileStorageProvider;

        public FileService(
            IConfiguration configuration,
            IFileStorageProvider fileStorageProvider)
        {
            _configuration = configuration;
            _fileStorageProvider = fileStorageProvider;
        }

        public async Task<ApiResult<FileUploadResponse>> UploadAsync(IFormFile file, string folder)
        {
            if (file == null || file.Length == 0)
            {
                return ApiResult<FileUploadResponse>.Failure("FILE_EMPTY", "Uploaded file cannot be empty.");
            }

            var ext = Path.GetExtension(file.FileName).ToLowerInvariant();
            var allowedExtensions = new[] { ".jpg", ".jpeg", ".png", ".webp", ".gif", ".pdf", ".doc", ".docx" };
            if (!allowedExtensions.Contains(ext))
            {
                return ApiResult<FileUploadResponse>.Failure("INVALID_FILE_TYPE", "Unsupported file format.");
            }

            var maxMb = int.TryParse(_configuration["FileStorage:MaximumFileSizeMb"], out var m) ? m : 10;
            if (file.Length > maxMb * 1024 * 1024)
            {
                return ApiResult<FileUploadResponse>.Failure("FILE_TOO_LARGE", $"File size exceeds the {maxMb}MB limit.");
            }

            try
            {
                var result = await _fileStorageProvider.UploadAsync(file, folder);
                return ApiResult<FileUploadResponse>.Success(result, "File uploaded successfully.");
            }
            catch (ArgumentException)
            {
                return ApiResult<FileUploadResponse>.Failure("INVALID_FOLDER", "Folder may contain only letters, numbers, '-' and '_'.");
            }
        }

        public async Task<Stream> DownloadAsync(string storedFileName, string folder)
        {
            return await _fileStorageProvider.DownloadAsync(storedFileName, folder);
        }
    }
}
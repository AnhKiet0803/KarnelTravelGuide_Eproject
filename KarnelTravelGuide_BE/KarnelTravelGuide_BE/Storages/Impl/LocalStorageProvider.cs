using System.Text.RegularExpressions;
using KarnelTravelGuide_BE.DTOs.Files;

namespace KarnelTravelGuide_BE.Storages.Impl
{
    public class LocalStorageProvider : IFileStorageProvider
    {
        // One folder level only: letters, digits, '-' and '_' (no '.', '/', '\', ':').
        private static readonly Regex SafeFolder = new(@"^[A-Za-z0-9_-]{1,50}$", RegexOptions.Compiled);
        // Stored names are "{guid}{ext}", so no path separators and no leading dot.
        private static readonly Regex SafeFileName = new(@"^[A-Za-z0-9_-]{1,100}(\.[A-Za-z0-9]{1,10})?$", RegexOptions.Compiled);

        private readonly IWebHostEnvironment _env;

        public LocalStorageProvider(IWebHostEnvironment env)
        {
            _env = env;
        }

        public string Name => "Local";

        public async Task<FileUploadResponse> UploadAsync(IFormFile file, string folder)
        {
            var extension = Path.GetExtension(file.FileName).ToLowerInvariant();
            var fileId = Guid.NewGuid().ToString("N");
            var storedFileName = $"{fileId}{extension}";

            var physicalPath = ResolvePath(folder, storedFileName);
            Directory.CreateDirectory(Path.GetDirectoryName(physicalPath)!);

            await using var stream = new FileStream(physicalPath, FileMode.Create);
            await file.CopyToAsync(stream);

            return new FileUploadResponse
            {
                FileId = fileId,
                StoredFileName = storedFileName,
                OriginalFileName = Path.GetFileName(file.FileName),
                ContentType = file.ContentType,
                Size = file.Length,
                Url = $"/uploads/{folder}/{storedFileName}",
                Provider = Name
            };
        }

        public Task<Stream> DownloadAsync(string storedFileName, string folder)
        {
            var physicalPath = ResolvePath(folder, storedFileName, throwNotFound: true);
            if (!File.Exists(physicalPath))
            {
                throw new FileNotFoundException("File not found", storedFileName);
            }
            Stream stream = new FileStream(physicalPath, FileMode.Open, FileAccess.Read);
            return Task.FromResult(stream);
        }

        public Task<bool> DeleteAsync(string storedFileName, string folder)
        {
            var physicalPath = ResolvePath(folder, storedFileName, throwNotFound: true);
            if (File.Exists(physicalPath))
            {
                File.Delete(physicalPath);
                return Task.FromResult(true);
            }
            return Task.FromResult(false);
        }

        /// <summary>
        /// Builds a path inside wwwroot/uploads and refuses anything that could escape it
        /// (e.g. folder "..\.." would otherwise expose appsettings files).
        /// </summary>
        private string ResolvePath(string folder, string fileName, bool throwNotFound = false)
        {
            if (folder == null || fileName == null || !SafeFolder.IsMatch(folder) || !SafeFileName.IsMatch(fileName))
            {
                // Reads/deletes answer "not found" so callers cannot probe the file system.
                if (throwNotFound) throw new FileNotFoundException("File not found", fileName);
                throw new ArgumentException("Invalid folder or file name.");
            }

            var rootPath = _env.WebRootPath ?? Path.Combine(_env.ContentRootPath, "wwwroot");
            var uploadsRoot = Path.GetFullPath(Path.Combine(rootPath, "uploads")) + Path.DirectorySeparatorChar;
            var fullPath = Path.GetFullPath(Path.Combine(uploadsRoot, folder, fileName));

            if (!fullPath.StartsWith(uploadsRoot, StringComparison.OrdinalIgnoreCase))
            {
                if (throwNotFound) throw new FileNotFoundException("File not found", fileName);
                throw new ArgumentException("Invalid folder or file name.");
            }
            return fullPath;
        }
    }
}

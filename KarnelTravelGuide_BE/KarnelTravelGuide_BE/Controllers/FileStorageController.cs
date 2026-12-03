using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using KarnelTravelGuide_BE.DTOs.Files;
using KarnelTravelGuide_BE.Models;
using KarnelTravelGuide_BE.Services;

namespace KarnelTravelGuide_BE.Controllers
{
    [ApiController]
    [Route("api/files")]
    public class FileStorageController : ControllerBase
    {
        private readonly IFileService _fileService;

        public FileStorageController(IFileService fileService)
        {
            _fileService = fileService;
        }

        [HttpPost("upload")]
        [Authorize]
        public async Task<ActionResult<ApiResult<FileUploadResponse>>> Upload(
            IFormFile file,
            [FromQuery] string folder = "general")
        {
            var result = await _fileService.UploadAsync(file, folder);
            if (!result.IsSuccess)
            {
                return BadRequest(result);
            }
            return Ok(result);
        }

        [HttpGet("{folder}/{fileName}")]
        [AllowAnonymous]
        public async Task<IActionResult> Download(string folder, string fileName)
        {
            try
            {
                var stream = await _fileService.DownloadAsync(fileName, folder);
                var contentType = "application/octet-stream";
                return File(stream, contentType, fileName);
            }
            catch (FileNotFoundException)
            {
                return NotFound(ApiResult<string>.Failure("FILE_NOT_FOUND", "File not found."));
            }
        }
    }
}

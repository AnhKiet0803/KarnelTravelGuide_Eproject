namespace KarnelTravelGuide_BE.DTOs.Common
{
    public class QueryParameters
    {
        private const int MaxPageSize = 1000;
        private int _pageSize = 10;
        private int _page = 1;

        public int Page
        {
            get => _page;
            set => _page = value < 1 ? 1 : value;
        }

        public int PageSize
        {
            get => _pageSize;
            set => _pageSize = value > MaxPageSize ? MaxPageSize : (value < 1 ? 10 : value);
        }

        public string? Keyword { get; set; }
        public string? SortBy { get; set; }
        public string? SortDirection { get; set; } = "asc"; // "asc" or "desc"
    }
}

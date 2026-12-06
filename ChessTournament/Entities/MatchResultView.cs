namespace ChessTournament.Entities
{
    public class MatchResultView
    {
        public string TournamentName { get; set; } = string.Empty;
        public string Player1Name { get; set; } = string.Empty;
        public string Player2Name { get; set; } = string.Empty;
        public decimal? ResultScore { get; set; }
    }
}

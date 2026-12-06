namespace ChessTournament.Entities
{
    public class RatingHistory
    {
        public uint Id { get; set; }
        public uint PlayerId { get; set; }
        public uint? MatchId { get; set; }
        public decimal RatingBefore { get; set; }
        public decimal RatingAfter { get; set; }
        public decimal ExpectedScore { get; set; }

        public Player? Player { get; set; }
    }
}

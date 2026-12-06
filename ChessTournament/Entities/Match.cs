namespace ChessTournament.Entities
{
    public class Match
    {
        public uint Id { get; set; }
        public uint TournamentId { get; set; }
        public uint Player1Id { get; set; }
        public uint Player2Id { get; set; }
        public decimal? Player1Score { get; set; }
        public DateTime MatchDate { get; set; }

        public Tournament? Tournament { get; set; }
        public Player? Player1 { get; set; }
        public Player? Player2 { get; set; }
    }
}

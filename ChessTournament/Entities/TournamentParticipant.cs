namespace ChessTournament.Entities
{
    public class TournamentParticipant
    {
        public uint TournamentId { get; set; }
        public uint PlayerId { get; set; }
        public decimal TournamentScore { get; set; } = 0.0m;

        public Tournament? Tournament { get; set; }
        public Player? Player { get; set; }
    }
}

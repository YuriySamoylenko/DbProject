namespace ChessTournament.Entities
{
    public class Player
    {
        public uint Id { get; set; }
        public uint UserId { get; set; }
        public string? Address { get; set; }
        public decimal CurrentRating { get; set; } = 1200.00m;

        public UserAccount? User { get; set; }
    }
}

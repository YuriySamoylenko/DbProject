using System.ComponentModel.DataAnnotations;

namespace ChessTournament.Entities
{
    public class Tournament
    {
        public uint Id { get; set; }
        [Required] public string Name { get; set; } = string.Empty;
        public string Level { get; set; } = "Local"; // ENUM
        public string Periodicity { get; set; } = "One-time"; // ENUM
        public DateTime StartDate { get; set; } = DateTime.Today;
        public DateTime EndDate { get; set; } = DateTime.Today.AddDays(7);

        public ICollection<Match> Matches { get; set; }
    }
}

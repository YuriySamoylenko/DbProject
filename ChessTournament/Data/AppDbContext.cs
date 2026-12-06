using ChessTournament.Entities;
using Microsoft.EntityFrameworkCore;
using Match = ChessTournament.Entities.Match;

namespace ChessTournament.Data
{
    public class AppDbContext(DbContextOptions<AppDbContext> options) : DbContext(options)
    {
        public DbSet<Role> Roles => Set<Role>();
        public DbSet<UserAccount> UserAccounts => Set<UserAccount>();
        public DbSet<Player> Players => Set<Player>();
        public DbSet<Tournament> Tournaments => Set<Tournament>();
        public DbSet<Match> Matches => Set<Match>();
        public DbSet<MatchResultView> MatchResultsView => Set<MatchResultView>();
        public DbSet<TournamentParticipant> TournamentParticipants => Set<TournamentParticipant>();
        public DbSet<RatingHistory> RatingHistories => Set<RatingHistory>();

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            // Мапінг View (без ключа)
            modelBuilder.Entity<MatchResultView>()
                .HasNoKey()
                .ToView("vw_TournamentMatches_Results");

            // Зв'язок 1:1 Player -> UserAccount
            modelBuilder.Entity<Player>()
                .HasOne(p => p.User)
                .WithOne()
                .HasForeignKey<Player>(p => p.UserId);

            // Зв'язки для Matches
            modelBuilder.Entity<Match>()
                .HasOne(m => m.Player1)
                .WithMany()
                .HasForeignKey(m => m.Player1Id);

            modelBuilder.Entity<Match>()
                .HasOne(m => m.Player2)
                .WithMany()
                .HasForeignKey(m => m.Player2Id);

            modelBuilder.Entity<TournamentParticipant>()
                .HasKey(tp => new { tp.TournamentId, tp.PlayerId });
        }

        // Виклик процедури обробки результату матчу
        public async Task ProcessMatchResultAsync(uint matchId, decimal player1Score)
        {
            await Database.ExecuteSqlInterpolatedAsync(
                $"CALL sp_ProcessMatchResult({matchId}, {player1Score})");
        }
    }
}

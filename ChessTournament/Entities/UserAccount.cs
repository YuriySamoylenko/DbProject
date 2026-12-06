namespace ChessTournament.Entities
{
    public class UserAccount
    {
        public uint Id { get; set; }
        public byte RoleId { get; set; }
        public string Email { get; set; } = string.Empty;
        public string PasswordHash { get; set; } = string.Empty;
        public string FirstName { get; set; } = string.Empty;
        public string LastName { get; set; } = string.Empty;
        public string? PhoneNumber { get; set; }

        public Role? Role { get; set; }
    }
}

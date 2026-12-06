-- 1. Створення таблиці довідника ролей
CREATE TABLE Roles (
    Id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Створення таблиці облікових записів (базовий профіль)
CREATE TABLE UserAccounts (
    Id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    RoleId TINYINT UNSIGNED NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE,
    PasswordHash VARCHAR(128) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    PhoneNumber VARCHAR(20) NULL,
    FOREIGN KEY (RoleId) REFERENCES Roles(Id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Створення таблиці шахістів (1:1 з UserAccounts)
CREATE TABLE Players (
    Id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    UserId INT UNSIGNED NOT NULL UNIQUE,
    Address VARCHAR(200) NULL,
    CurrentRating DECIMAL(6,2) UNSIGNED NOT NULL DEFAULT 1200.00,
    FOREIGN KEY (UserId) REFERENCES UserAccounts(Id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Створення таблиці турнірів
CREATE TABLE Tournaments (
    Id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Level ENUM('District', 'Local', 'Regional', 'National', 'International') NOT NULL,
    Periodicity ENUM('Monthly', 'Quarterly', 'Yearly', 'One-time') NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 5. Створення асоціативної таблиці учасників турнірів (з полем TournamentScore з рефакторингу)
CREATE TABLE TournamentParticipants (
    TournamentId INT UNSIGNED NOT NULL,
    PlayerId INT UNSIGNED NOT NULL,
    RegistrationDate TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    TournamentScore DECIMAL(4,1) UNSIGNED NOT NULL DEFAULT 0.0,
    PRIMARY KEY (TournamentId, PlayerId),
    FOREIGN KEY (TournamentId) REFERENCES Tournaments(Id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (PlayerId) REFERENCES Players(Id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 6. Створення таблиці матчів (з індексами)
CREATE TABLE Matches (
    Id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    TournamentId INT UNSIGNED NOT NULL,
    Player1Id INT UNSIGNED NOT NULL,
    Player2Id INT UNSIGNED NOT NULL,
    Player1Score DECIMAL(2,1) NULL,
    MatchDate DATETIME NOT NULL,
    FOREIGN KEY (TournamentId) REFERENCES Tournaments(Id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (Player1Id) REFERENCES Players(Id) ON DELETE RESTRICT ON UPDATE CASCADE,
    FOREIGN KEY (Player2Id) REFERENCES Players(Id) ON DELETE RESTRICT ON UPDATE CASCADE,
    INDEX IDX_Tournament (TournamentId),
    INDEX IDX_Players (Player1Id, Player2Id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 7. Створення таблиці історії рейтингів (з оптимізованим композитним індексом)
CREATE TABLE RatingHistories (
    Id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    PlayerId INT UNSIGNED NOT NULL,
    MatchId INT UNSIGNED NOT NULL,
    RatingBefore DECIMAL(6,2) UNSIGNED NOT NULL,
    ExpectedScore DECIMAL(5,4) UNSIGNED NOT NULL,
    RatingAfter DECIMAL(6,2) UNSIGNED NOT NULL,
    FOREIGN KEY (PlayerId) REFERENCES Players(Id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (MatchId) REFERENCES Matches(Id) ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX IDX_PlayerHistory (PlayerId ASC, Id DESC)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 8. Створення представлення (View) для зручного виведення результатів матчів
CREATE VIEW vw_TournamentMatches_Results AS
SELECT 
    t.Name AS TournamentName,
    CONCAT(ua1.FirstName, ' ', ua1.LastName) AS Player1Name,
    CONCAT(ua2.FirstName, ' ', ua2.LastName) AS Player2Name,
    m.Player1Score AS ResultScore
FROM Matches m
JOIN Tournaments t ON m.TournamentId = t.Id
JOIN Players p1 ON m.Player1Id = p1.Id
JOIN UserAccounts ua1 ON p1.UserId = ua1.Id
JOIN Players p2 ON m.Player2Id = p2.Id
JOIN UserAccounts ua2 ON p2.UserId = ua2.Id;


DELIMITER //
CREATE TRIGGER trg_AfterMatchUpdate
AFTER UPDATE ON Matches
FOR EACH ROW
BEGIN
    -- Check if result has been added/updated
    IF NEW.Player1Score IS NOT NULL AND (OLD.Player1Score IS NULL OR NEW.Player1Score != OLD.Player1Score) THEN
        
        -- Add points to player 1
        UPDATE TournamentParticipants
        SET TournamentScore = TournamentScore + NEW.Player1Score
        WHERE TournamentId = NEW.TournamentId AND PlayerId = NEW.Player1Id;

        -- Add points to player 2 (1.0 - result of player 1)
        UPDATE TournamentParticipants
        SET TournamentScore = TournamentScore + (1.0 - NEW.Player1Score)
        WHERE TournamentId = NEW.TournamentId AND PlayerId = NEW.Player2Id;
        
    END IF;
END //
DELIMITER ;



DELIMITER //
CREATE FUNCTION fn_GetExpectedScore(RatingA DECIMAL(6,2), RatingB DECIMAL(6,2))
RETURNS DECIMAL(5,4)
DETERMINISTIC
BEGIN
    DECLARE expected DECIMAL(5,4);
    -- Formula ELO: E_a = 1 / (1 + 10^((R_b - R_a)/400))
    SET expected = 1.0 / (1.0 + POW(10, (RatingB - RatingA) / 400.0));
    RETURN expected;
END //
DELIMITER ;


DELIMITER //
CREATE PROCEDURE sp_ProcessMatchResult(
    IN p_MatchId INT UNSIGNED,
    IN p_Player1Score DECIMAL(2,1)
)
BEGIN
    DECLARE v_Player1Id INT UNSIGNED;
    DECLARE v_Player2Id INT UNSIGNED;
    DECLARE v_Rating1 DECIMAL(6,2);
    DECLARE v_Rating2 DECIMAL(6,2);
    DECLARE v_Expected1 DECIMAL(5,4);
    DECLARE v_Expected2 DECIMAL(5,4);
    DECLARE v_NewRating1 DECIMAL(6,2);
    DECLARE v_NewRating2 DECIMAL(6,2);

    START TRANSACTION;

    -- Get match info and current players score
    SELECT m.Player1Id, m.Player2Id, p1.CurrentRating, p2.CurrentRating
    INTO v_Player1Id, v_Player2Id, v_Rating1, v_Rating2
    FROM Matches m
    JOIN Players p1 ON m.Player1Id = p1.Id
    JOIN Players p2 ON m.Player2Id = p2.Id
    WHERE m.Id = p_MatchId FOR UPDATE;

    -- Calculate expected score
    SET v_Expected1 = fn_GetExpectedScore(v_Rating1, v_Rating2);
    SET v_Expected2 = fn_GetExpectedScore(v_Rating2, v_Rating1);

    -- Calculate new ratings (K = 20)
    SET v_NewRating1 = v_Rating1 + 20 * (p_Player1Score - v_Expected1);
    SET v_NewRating2 = v_Rating2 + 20 * ((1.0 - p_Player1Score) - v_Expected2);

    -- 1. Update match result (call trigger trg_AfterMatchUpdate)
    UPDATE Matches SET Player1Score = p_Player1Score WHERE Id = p_MatchId;

    -- 2. Update current rating in player profile
    UPDATE Players SET CurrentRating = v_NewRating1 WHERE Id = v_Player1Id;
    UPDATE Players SET CurrentRating = v_NewRating2 WHERE Id = v_Player2Id;

    -- 3. Save rating history for both players
    INSERT INTO RatingHistories (PlayerId, MatchId, RatingBefore, ExpectedScore, RatingAfter)
    VALUES (v_Player1Id, p_MatchId, v_Rating1, v_Expected1, v_NewRating1),
           (v_Player2Id, p_MatchId, v_Rating2, v_Expected2, v_NewRating2);

    COMMIT;
END //
DELIMITER ;
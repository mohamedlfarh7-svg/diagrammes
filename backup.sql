CREATE TABLE membres (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    role VARCHAR(50) DEFAULT 'user',
    date_creation DATETIME DEFAULT CURRENT_TIMESTAMP
);



CREATE TABLE projets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(150) NOT NULL,
    budget DECIMAL(10,2) NOT NULL,
    type ENUM('court','long') NOT NULL,
    membre_id INT,
    FOREIGN KEY (membre_id) REFERENCES membres(id)
        ON DELETE RESTRICT
);



CREATE TABLE activites (
    id INT AUTO_INCREMENT PRIMARY KEY,
    projet_id INT NOT NULL,
    description TEXT NOT NULL,
    date_activite DATE NOT NULL,
    FOREIGN KEY (projet_id) REFERENCES projets(id)
        ON DELETE CASCADE
);

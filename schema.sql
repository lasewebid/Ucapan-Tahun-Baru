CREATE TABLE gift_entries (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  recipient_name VARCHAR(100) NULL,
  sender_name VARCHAR(80) NOT NULL,
  payment_method ENUM('gopay', 'bri') NOT NULL,
  amount_idr INT UNSIGNED NOT NULL,
  message VARCHAR(300) NULL,
  status ENUM('pending', 'verified', 'rejected') NOT NULL DEFAULT 'pending',
  proof_note VARCHAR(255) NULL,
  INDEX idx_status_created (status, created_at)
);

CREATE TABLE guestbook_entries (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  recipient_name VARCHAR(100) NULL,
  author_name VARCHAR(80) NOT NULL,
  message VARCHAR(500) NOT NULL,
  INDEX idx_created (created_at)
);

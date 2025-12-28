CREATE TABLE Customer (
    customer_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    citizen_id VARCHAR(20)  NOT NULL UNIQUE,   
    phone_number VARCHAR(15)  NOT NULL UNIQUE,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Account (
    account_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    account_number VARCHAR(30) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL,
    balance DECIMAL(18,2) NOT NULL CHECK (balance >= 0),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_account_customer
        FOREIGN KEY (customer_id)
        REFERENCES Customer(customer_id)
);

CREATE TABLE Partner (
    partner_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    partner_code VARCHAR(50) NOT NULL UNIQUE,
    partner_name VARCHAR(100) NOT NULL,
    bank_account VARCHAR(50),
    status VARCHAR(20) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE TuitionBill (
    bill_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    partner_id BIGINT NOT NULL,
    external_bill_code VARCHAR(50) NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    amount DECIMAL(18,2) NOT NULL CHECK (amount > 0),
    due_date DATE,
    status VARCHAR(20) DEFAULT 'UNPAID',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_partner_bill
        UNIQUE (partner_id, external_bill_code),

    CONSTRAINT fk_bill_partner
        FOREIGN KEY (partner_id)
        REFERENCES Partner(partner_id)
);

CREATE TABLE Transaction (
    transaction_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    account_id BIGINT NOT NULL,
    bill_id BIGINT NOT NULL,
    amount DECIMAL(18,2) NOT NULL CHECK (amount > 0),
    transaction_type VARCHAR(20) DEFAULT 'TUITION_PAYMENT',
    status VARCHAR(20) DEFAULT 'PENDING',
    transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_bill_paid_once
        UNIQUE (bill_id),

    CONSTRAINT fk_tx_account
        FOREIGN KEY (account_id)
        REFERENCES Account(account_id),

    CONSTRAINT fk_tx_bill
        FOREIGN KEY (bill_id)
        REFERENCES TuitionBill(bill_id)
);
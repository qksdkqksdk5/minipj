-- DB
-- us_stock
CREATE DATABASE us_stock;

-- 테이블
-- nasdaq_company, stock

-- adj_close(시간외 종가)  = 15:40 ~ 16:00 사이에 이루어진 시간외 단일가
-- 매매의 마지막 체결 가격 ( 가장 늦은 체결 가격 )
CREATE TABLE nasdaq_company (
    symbol VARCHAR(255),
    company_name VARCHAR(255),
    country VARCHAR(255),
    ipo_year INT,
    sector VARCHAR(255),
    industry VARCHAR(255),
    last_crawel_date_stock DATETIME,
    is_delete VARCHAR(5),
    open DECIMAL(18, 2),
    high DECIMAL(18, 2),
    Low DECIMAL(18, 2),
    close DECIMAL(18, 2),
    adj_close DECIMAL(18, 2),
    volume BIGINT
);
--주키 추가하는 sql
ALTER TABLE nasdaq_company ADD PRIMARY KEY(symbol);

CREATE TABLE stock( 
    date DATETIME, 
    symbol VARCHAR(255), 
    open DECIMAL (18,2), 
    high DECIMAL (18,2), 
    Low DECIMAL (18,2), 
    close DECIMAL (18,2), 
    adj_close DECIMAL (18,2), 
    volume BIGINT
);
CREATE INDEX ix_stock_1 ON stock(date, symbol);
CREATE INDEX ix_stock_2 ON stock(symbol, date);

INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('TSLA', 'Tesla Inc. Common Stock', 2010, 'Capital Goods', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('MSFT', 'Microsoft Corporation Common Stock', 1986, 'Technology', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('AMZN', 'Amazon. com Inc. Common Stock', 1997, 'Consumer Services', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('AAPL', 'Apple Inc. Common Stock','1980', 'Technology', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('INTC', 'Intel Corporation Common Stock', NULL, 'Technology', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('NVDA', 'NVIDIA Corporation Common Stock', 1999, 'Technology', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('AMD', 'Advanced Micro Devices Inc. Common Stock', NULL, 'Technology', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('META', 'Meta Platforms, Inc.', 2012, 'Technology', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('AMPG', 'AMPG, Inc.', 2012, '', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('CAR', 'CAR, Inc.', 2012, '', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('UAN', 'UAN, Inc.', 2012, '', 'K2');
INSERT INTO nasdaq_company (symbol, company_name, ipo_year, sector, industry)
VALUES ('BHR', 'BHR, Inc.', 2012, '', 'K2');

select * from nasdaq_company;
select * from stock order by symbol LIMIT 10;

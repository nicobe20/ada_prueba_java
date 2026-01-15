CREATE TABLE company (
    id_company INT PRIMARY KEY,
    codigo_company VARCHAR(50) UNIQUE NOT NULL,
    name_company VARCHAR(100),
    description_company VARCHAR(200)
);

CREATE TABLE application (
    app_id INT PRIMARY KEY,
    app_code VARCHAR(50) UNIQUE NOT NULL,
    app_name VARCHAR(100),
    app_description VARCHAR(200)
);


CREATE TABLE version (
    version_id INT PRIMARY KEY,
    app_id INT UNIQUE,
    version VARCHAR(20),
    version_description VARCHAR(100),
    CONSTRAINT fk_version_app
        FOREIGN KEY (app_id)
        REFERENCES application(app_id)
);

CREATE TABLE version_company (
    version_company_id SERIAL PRIMARY KEY,
    company_id INT UNIQUE,
    version_id INT,
    version_company_description VARCHAR(100),

    CONSTRAINT fk_vc_company
        FOREIGN KEY (company_id)
        REFERENCES company(id_company),

    CONSTRAINT fk_vc_version
        FOREIGN KEY (version_id)
        REFERENCES version(version_id)
);


CREATE TABLE tmp_llenar_campos (
    id_company INTEGER,
    codigo_company VARCHAR(50),
    name_company VARCHAR(100),
    description_company VARCHAR(200),

    app_id INTEGER,
    app_code VARCHAR(50),
    app_name VARCHAR(100),
    app_description VARCHAR(200),

    version_id INTEGER,
    version VARCHAR(20),
    version_description VARCHAR(100),

    version_company_id INTEGER,
    company_id INTEGER,
    version_company_description VARCHAR(100)
);
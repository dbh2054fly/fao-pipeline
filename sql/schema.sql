CREATE TABLE aquaculture_fact (
    country_code TEXT NOT NULL REFERENCES countries(code),
    species_code TEXT NOT NULL REFERENCES species(code),
    waterarea_code TEXT NOT NULL REFERENCES waterareas(code),
    production_code TEXT NOT NULL REFERENCES productionmethods(code),
    production_quantity_tonnes NUMERIC NOT NULL,
    production_value_usd_thousands NUMERIC NOT NULL,
    year INT NOT NULL,
    data_status TEXT NOT NULL,
    PRIMARY KEY (country_code, species_code, waterarea_code, production_code, year)
);

CREATE TABLE countries (
    code INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    official_name TEXT NOT NULL,
    continent TEXT NOT NULL,
    economic_class TEXT NOT NULL,
    region TEXT NOT NULL
);

CREATE TABLE species (
    code TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    scientific_name TEXT NOT NULL,
    major_group TEXT NOT NULL,
    isscaap_group TEXT NOT NULL,
    cpc_classification TEXT NOT NULL,
    cpc_classification_group TEXT NOT NULL
);

CREATE TABLE waterareas (
    code INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    ocean_group TEXT NOT NULL,
    is_inland BOOLEAN NOT NULL
);

CREATE TABLE productionmethods (
    code TEXT PRIMARY KEY,
    name TEXT NOT NULL
);
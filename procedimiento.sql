CREATE OR REPLACE FUNCTION insertar_datos_desde_tmp()
RETURNS void AS $$
DECLARE
    reg RECORD;

    CTemporal CURSOR FOR
        SELECT * FROM tmp_llenar_campos;
BEGIN
    OPEN CTemporal;

    LOOP
        FETCH CTemporal INTO reg;
        EXIT WHEN NOT FOUND;

        -- Insertar en COMPANY
        INSERT INTO company (
            id_company,
            codigo_company,
            name_company,
            description_company
        )
        VALUES (
            reg.id_company,
            reg.codigo_company,
            reg.name_company,
            reg.description_company
        );

        -- Insertar en APPLICATION
        INSERT INTO application (
            app_id,
            app_code,
            app_name,
            app_description
        )
        VALUES (
            reg.app_id,
            reg.app_code,
            reg.app_name,
            reg.app_description
        );

        -- Insertar en VERSION
        INSERT INTO version (
            version_id,
            app_id,
            version,
            version_description
        )
        VALUES (
            reg.version_id,
            reg.app_id,
            reg.version,
            reg.version_description
        );

        -- Insertar en VERSION_COMPANY
        INSERT INTO version_company (
            version_company_id,
            company_id,
            version_id,
            version_company_description
        )
        VALUES (
            reg.version_company_id,
            reg.company_id,
            reg.version_id,
            reg.version_company_description
        );

    END LOOP;

    CLOSE CTemporal;
END;
$$ LANGUAGE plpgsql;

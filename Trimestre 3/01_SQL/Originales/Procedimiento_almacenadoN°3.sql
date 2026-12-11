CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_registrar_usuario`(
    IN p_nombre VARCHAR(50),
    IN p_apellido VARCHAR(50),
    IN p_contraseña VARCHAR(200),
    IN p_id_tipo_documento INT
)
BEGIN
    DECLARE v_contraseña_hash VARCHAR(255);

    main_block: BEGIN

        IF p_nombre IS NULL OR TRIM(p_nombre) = '' THEN
            SELECT 'Error: El nombre es obligatorio' AS mensaje;
            LEAVE main_block;
        END IF;

        IF p_apellido IS NULL OR TRIM(p_apellido) = '' THEN
            SELECT 'Error: El apellido es obligatorio' AS mensaje;
            LEAVE main_block;
        END IF;

        IF p_contraseña IS NULL OR TRIM(p_contraseña) = '' THEN
            SELECT 'Error: La contraseña es obligatoria' AS mensaje;
            LEAVE main_block;
        END IF;

        IF NOT EXISTS (
            SELECT 1
            FROM Tipo_Documento
            WHERE id_Tipo_Documento = p_id_tipo_documento
        ) THEN
            SELECT 'Error: Tipo de documento no válido' AS mensaje;
            LEAVE main_block;
        END IF;

        CALL p_encriptar_contraseña_sha2(TRIM(p_contraseña), v_contraseña_hash);

        INSERT INTO Usuarios_Restaurante (
            Nombre,
            Apellido,
            Contraseña_hash,
            id_Tipo_Documento,
            id_Roles_Usuarios
        ) VALUES (
            TRIM(p_nombre),
            TRIM(p_apellido),
            v_contraseña_hash,
            p_id_tipo_documento,
            3
        );

        SELECT 
            'Usuario registrado correctamente' AS mensaje,
            LAST_INSERT_ID() AS id_usuario;

    END main_block;
END
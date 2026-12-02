-- Ajuste masivo de precios: suma p_delta (puede ser negativo) a precio_kg de todos los filamentos.
-- Garantiza que precio_kg nunca quede por debajo de 1.
-- Devuelve la cantidad de filas actualizadas.

CREATE OR REPLACE FUNCTION ajustar_precios_filamentos(p_delta numeric)
RETURNS integer
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  v_count integer;
BEGIN
  UPDATE filamentos
  SET precio_kg = GREATEST(1, precio_kg + p_delta),
      updated_at = NOW()
  WHERE precio_kg IS NOT NULL;

  GET DIAGNOSTICS v_count = ROW_COUNT;
  RETURN v_count;
END;
$$;

SELECT
compound_id,
chem_series,
clogp,
mw_norm,
pic50
FROM sar_compounds
ORDER BY chem_series, compound_id;

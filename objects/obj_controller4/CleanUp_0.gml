/// @description Inserir descrição aqui
// Você pode escrever seu código neste editor

if (ds_exists(terrain,  ds_type_grid)) ds_grid_destroy(terrain);

// só destrua terrainB (terrainA é o terrain)
if (ds_exists(terrainB, ds_type_grid)) ds_grid_destroy(terrainB);





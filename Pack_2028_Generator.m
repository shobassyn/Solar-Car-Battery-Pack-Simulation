import simscape.battery.builder.*


cylinder_geom = CylindricalGeometry(Height = simscape.Value(0.0710,"m"), Radius = simscape.Value(0.0217,"m"));
batterycell = Cell(Geometry = cylinder_geom);
batterycell.CellModelOptions
;batterycell.CellModelOptions.BlockParameters.thermal_port = "model";
batterycell.CellModelOptions.BlockParameters.T_dependence = "yes";
batterycell.CellModelOptions.BlockParameters.SOC_port = "yes";
% batterycell.CellModelOptions.prm_age_capacity = 0.9;
% batterycell.CellModelOptions.BlockParameters.prm_age_modeling = "equation";
batterycell.Mass = simscape.Value(74.50,"g");
batterycell.Energy = simscape.Value(3.6*6.5,"W*hr");
batterycell.Capacity = simscape.Value(6.500, "A*hr");

%-----------------------------------------------------------------
parallelassembly = ParallelAssembly(Cell = batterycell, NumParallelCells = 7,Topology="Square",Rows=7,InterCellGap=simscape.Value(24.52,"mm"),ModelResolution="Detailed");

%-----------------------------------------------------------------
module = Module(ParallelAssembly = parallelassembly,NumSeriesAssemblies = 32, InterParallelAssemblyGap = simscape.Value(24.52,"mm"));
module.ModelResolution = "Detailed";
module.AmbientThermalPath= "CellBasedThermalResistance";
module.CoolantThermalPath = "CellBasedThermalResistance";
% module.CoolingPlate = "Top";
module.BalancingStrategy = "Passive";
Thermal_Nodes = module.ThermalNodes.Bottom.NumNodes;
% batteryImage = BatteryChart(Parent = tiledlayout(1,1,"Parent",uifigure(Color="w"),"TileSpacing","compact"), Battery = module);

%-----------------------------------------------------------------
moduleassembly = ModuleAssembly(Module = module,InterModuleGap = simscape.Value(0.05,"m"),StackingAxis="Y",NumLevels=1,CircuitConnection="Series");
% moduleassembly.CoolingPlate = "Bottom"
moduleassembly.BalancingStrategy = "Passive";
moduleassembly.AmbientThermalPath= "CellBasedThermalResistance";
moduleassembly.CoolantThermalPath = "CellBasedThermalResistance";

%-----------------------------------------------------------------
pack = Pack(ModuleAssembly = moduleassembly,InterModuleAssemblyGap = simscape.Value(0.015,"m"));
pack.BalancingStrategy = "Passive";
% pack.CoolingPlate = "Bottom"
pack.AmbientThermalPath= "CellBasedThermalResistance";
pack.CoolantThermalPath = "CellBasedThermalResistance";
%-----------------------------------------------------------------
buildBattery(pack,"LibraryName","Solar_Pack_2028")
batteryImage = BatteryChart(Parent = tiledlayout(1,1,"Parent",uifigure(Color="w"),"TileSpacing","compact"), Battery = pack);

%-----------------------------------------------------------------
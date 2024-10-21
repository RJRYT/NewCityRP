//vehicle of cruz
stock ReloadRjrVehObjects(vehicleid)
{
    if(!IsValidVehicle(vehicleid)) return 0;
    for(new i=0;i<MAX_VEH_OBJ;i++){
        if(IsValidDynamicObject(VehicleInfo[vehicleid][vModObjects][i])) DestroyDynamicObject(VehicleInfo[vehicleid][vModObjects][i]);
    }
    if(!VehicleInfo[vehicleid][vCustomObject]) return 0;
    switch(GetVehicleModel(vehicleid))
    {
        case 535:{
            VehicleInfo[vehicleid][vModObjects][0] = CreateDynamicObject(1006,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][0], vehicleid, 0.420, 1.802, 0.355, -3.799, 0.499, -0.599);

            VehicleInfo[vehicleid][vModObjects][1] = CreateDynamicObject(1006,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][1], vehicleid,  -0.416, 1.801, 0.365, 1.299, 1.000, -0.099);

            VehicleInfo[vehicleid][vModObjects][2] = CreateDynamicObject(19483,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(VehicleInfo[vehicleid][vModObjects][2],  0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][2], 0, "RJRYT", 60, "courier", 5, 1, -262144, 0, 1);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][2], vehicleid, 0.010, -2.651, -0.130, 0.000, 0.000, -91.300);

            VehicleInfo[vehicleid][vModObjects][3] = CreateDynamicObject(1146,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][3], vehicleid,  0.000, -0.460, 0.800, 0.000, 0.000, 0.000);
        }
    }
    return 1;
}
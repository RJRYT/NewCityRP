//vehicle of cruz
stock ReloadCruzVehObjects(vehicleid)
{
    if(!IsValidVehicle(vehicleid)) return 0;
    for(new i=0;i<MAX_VEH_OBJ;i++){
        if(IsValidDynamicObject(VehicleInfo[vehicleid][vModObjects][i])) DestroyDynamicObject(VehicleInfo[vehicleid][vModObjects][i]);
    }
    if(!VehicleInfo[vehicleid][vCustomObject]) return 0;
    switch(GetVehicleModel(vehicleid))
    {
        case 560:{
            VehicleInfo[vehicleid][vModObjects][0] = CreateDynamicObject(19483,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(VehicleInfo[vehicleid][vModObjects][0], 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][0], 0, "NCRP", 120, "Ariel", 50, 1, -15597824, 0, 1);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][0], vehicleid, -0.008, 1.991, 0.307, -0.200, -80.799, 89.899);

            VehicleInfo[vehicleid][vModObjects][1] = CreateDynamicObject(19483,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(VehicleInfo[vehicleid][vModObjects][1], 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][1], 0, "!BO$$ | FOUNDER", 120, "Ariel", 20, 1, -15597569, 0, 1);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][1], vehicleid, 0.037, -2.380, 0.162, 0.599, -0.299, -89.699);

            VehicleInfo[vehicleid][vModObjects][2] = CreateDynamicObject(19483,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(VehicleInfo[vehicleid][vModObjects][2], 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][2], 0, "Cruz_Annan", 120, "Ariel", 10, 1, -15616, 0, 1);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][2], vehicleid, -0.050, 0.631, 0.690, -0.799, -42.899, 88.599);

            VehicleInfo[vehicleid][vModObjects][3] = CreateDynamicObject(1146,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][3], vehicleid, -0.000, -2.190, 0.380, 0.000, 0.000, -0.599);

            VehicleInfo[vehicleid][vModObjects][4] = CreateDynamicObject(1053,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][4], vehicleid, 0.000, 0.161, 0.849, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][5] = CreateDynamicObject(1128,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][5], vehicleid, 0.000, 0.000, 0.209, 0.000, 0.000, 0.000);
        }
        
    }
    return 1;
}
//vehicle of cruz
stock ReloadRajuVehObjects(vehicleid)
{
    if(!IsValidVehicle(vehicleid)) return 0;
    for(new i=0;i<MAX_VEH_OBJ;i++){
        if(IsValidDynamicObject(VehicleInfo[vehicleid][vModObjects][i])) DestroyDynamicObject(VehicleInfo[vehicleid][vModObjects][i]);
    }
    if(!VehicleInfo[vehicleid][vCustomObject]) return 0;
    switch(GetVehicleModel(vehicleid))
    {
       
        case 589:{
            VehicleInfo[vehicleid][vModObjects][0] = CreateDynamicObject(19483,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(VehicleInfo[vehicleid][vModObjects][0],  0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][0], 0, "JOCKER", 130, "Quartz MS", 50, 0, -262144, 0, 1);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][0], vehicleid,  0.037, -2.290, 0.519, 0.499, -13.900, -91.200);

            VehicleInfo[vehicleid][vModObjects][1] = CreateDynamicObject(19483,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterial(VehicleInfo[vehicleid][vModObjects][1], 0, 10101, "2notherbuildsfe", "Bow_Abpave_Gen", 0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][1], 0, "NCRP", 120, "Ariel", 60, 0, -262144, 0, 1);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][1], vehicleid,  0.000, 1.584, 0.511, 0.499, -84.099, 90.999);
        }
    }
    return 1;
}
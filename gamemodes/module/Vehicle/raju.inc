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
       
        case 554:{
            VehicleInfo[vehicleid][vModObjects][0] = CreateDynamicObject(2662,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][0],  0, "ENTH AAN BRO SEEN AANO?", 80, "Fixedsys", 10, 0, -855646890, 0, 1);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][0], vehicleid,   -1.225, -1.551, 0.216, -11.500, -1.099, -90.299);
           

            VehicleInfo[vehicleid][vModObjects][1] = CreateDynamicObject(2662,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][1], 0, "NCRP", 20, "Fixedsys", 10, 0, -65536, 0, 0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][1], vehicleid,   -0.419, 2.652, -0.229, -360.000, 0.000, 180.000);

            VehicleInfo[vehicleid][vModObjects][2] = CreateDynamicObject(2662,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][2], 0, "JOKER", 40, "Engravers MT", 25, 0, -157998678, 0, 1);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][2], vehicleid,  -0.020, -2.919, 0.039, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][3] = CreateDynamicObject(2662,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            SetDynamicObjectMaterialText(VehicleInfo[vehicleid][vModObjects][3], 0, "HACKER BRO....", 50, "Fixedsys", 15, 0, -855646890, 0, 0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][3], vehicleid,  1.259, -1.161, -0.139, -6.989, 0.000, 90.000);

            VehicleInfo[vehicleid][vModObjects][4] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][4], vehicleid, -0.789, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][5] = CreateDynamicObject(1098,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][5], vehicleid, -0.300, -1.169, 0.150, 0.000, 0.000, 180.000);

            VehicleInfo[vehicleid][vModObjects][6] = CreateDynamicObject(1098,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][6], vehicleid, 0.000, -1.179, 0.150, 0.000, 0.000, 360.000);
            
            VehicleInfo[vehicleid][vModObjects][7] = CreateDynamicObject(1098,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][7], vehicleid, 0.299, -1.179, 0.150, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][8] = CreateDynamicObject(1005,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][8], vehicleid, 0.000, 1.761, 0.409, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][9] = CreateDynamicObject(1003,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][9], vehicleid, 0.000, -2.922, 0.339, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][10] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][10], vehicleid, 0.770, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][11] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][11], vehicleid, 0.590, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][12] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][12], vehicleid, 0.420, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][13] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][13], vehicleid, 0.250, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][14] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][14], vehicleid, 0.080, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][15] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][15], vehicleid, -0.099, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][16] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][16], vehicleid, -0.279, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][17] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][17], vehicleid, -0.449, 0.470, 0.939, 0.000, 0.000, 0.000);

            VehicleInfo[vehicleid][vModObjects][18] = CreateDynamicObject(19280,0.0,0.0,-1000.0,0.0,0.0,0.0,-1,-1,-1,300.0,300.0);
            AttachDynamicObjectToVehicle(VehicleInfo[vehicleid][vModObjects][18], vehicleid, -0.619, 0.470, 0.939, 0.000, 0.000, 0.000);

            


        }
    }
    return 1;
}
          
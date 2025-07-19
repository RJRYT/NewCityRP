# Server Stats


## Newbie join reward
 - 70000 in hand
 - Newbie package: 100000 in hand, FCR-900 bike worth of 220000, Bronze VIP for 6 days

## Server businesses

- BUSINESS_STORE
- BUSINESS_GUNSHOP
- BUSINESS_CLOTHES
- BUSINESS_GYM
- BUSINESS_RESTAURANT
- BUSINESS_BARCLUB
- BUSINESS_DEALERSHIP
- BUSINESS_TOOLSHOP
- BUSINESS_MOBILESHOP

## Businesses items prize range: 1 to 30000

## Current businesses prizes

- 24/7(Store): Radio 25k, GPS System 19k, Rope 8k, Music Player 30k, camers 25k, cigar 6k, watch 25k
- Ammunation(Gunshop): 9mm pistol, Shotgun & Bat are 30k(needs gun license). Ammo 1 = 30
- Clothes: clothes 3k(free for vip), glasses 2k, bandana 1k, hats 1.5k, misc clothing 1k
- gym: all are 1k
- food shop(restaurant): burger 2.5k, pizza 5k, milk 5k water 2.5k
- bar: all are 1k(water, sprunk, beer, wine. wisky)
- dealership: this is not using now
- toolshop: flashlight 18k, spraycan 7k, fishing rod 20k, mask 15k, repairkit 15k, acid 5k, baking soda 1k
- mobile shop: all phone 30k, sim 25k recharge (have plans)
Note: These are the unbalanced shop rates. these rates are fixed by the shop owners. So it can change anytime

## Recharge plans
```pawn
new const RechargePlans[][RechargeEnum] =
{
    //provider  type    price   validity    data    voice   sms
    {1,         1,      149,    28,         3000,     80,     50},
    {1,         1,      155,    30,         3000,     80,     50},
    {1,         1,      179,    28,         4000,     100,     60},
    {1,         1,      219,    42,         5000,     100,     60},
    {1,         1,      279,    84,         7000,     80,     50},
    {1,         2,      50,    28,         5000,     0,     0},
    {1,         2,      70,    28,         7000,     0,     0},
    {1,         3,      60,    28,         0,     50,     0},
    {1,         3,      90,    28,         0,     80,     0},
    {1,         3,      110,    28,         0,     100,     0},
    {1,         4,      20,    28,         0,     0,     50},
    {1,         4,      40,    28,         0,     0,     70},//
    {2,         1,      219,    28,         3000,     80,     50},
    {2,         1,      275,    30,         3000,     80,     50},
    {2,         1,      299,    28,         4000,     100,     60},
    {2,         1,      329,    42,         5000,     100,     60},
    {2,         1,      379,    84,         7000,     80,     50},
    {2,         2,      90,    28,         5000,     0,     0},
    {2,         2,      120,    28,         7000,     0,     0},
    {2,         3,      80,    28,         0,     50,     0},
    {2,         3,      110,    28,         0,     80,     0},
    {2,         3,      170,    28,         0,     100,     0},
    {2,         4,      70,    28,         0,     0,     50},
    {2,         4,      90,    28,         0,     0,     70},//
    {3,         1,      199,    28,         3000,     80,     50},
    {3,         1,      185,    30,         3000,     80,     50},
    {3,         1,      199,    28,         4000,     100,     60},
    {3,         1,      249,    42,         5000,     100,     60},
    {3,         1,      319,    84,         7000,     80,     50},
    {3,         2,      70,    28,         5000,     0,     0},
    {3,         2,      90,    28,         7000,     0,     0},
    {3,         3,      110,    28,         0,     50,     0},
    {3,         3,      140,    28,         0,     80,     0},
    {3,         3,      170,    28,         0,     100,     0},
    {3,         4,      50,    28,         0,     0,     50},
    {3,         4,      70,    28,         0,     0,     70}
};
```
- Providers: jio, idea & artel
- Types: Active plan, data addon, voice addon, sms addon
- Validity: in days
- Data: in MB
- Voice: 1 per minute
- SMS: 1 per sms

## Dealership Vehicles name model and its purchase rate as array

```pawn
new const vehicleArray[][carEnum] =
{
	//Category        //MODEL //PRICE
	{"Bikes",       	461, 180000}, // PCJ
	{"Bikes",       	462, 120000}, // Faggio
	{"Bikes",       	463, 180000}, // Freeway 
	{"Bikes",       	468, 150000}, // Sanchez
	{"Bikes",       	471, 320000}, // Quad bike
	{"Bikes",       	481, 10000}, // BMX
	{"Bikes",       	509, 12000}, // Jap bike
	{"Bikes",       	510, 1800}, // Mountain bike
	{"Bikes",       	521, 220000}, // FCR 
	{"Bikes",       	581, 190000}, //BF-400
	{"Bikes",       	586, 240000}, // Wayfer

	{"Cars",       		400, 720000},/*Landstalker*/
	{"Cars",       		554, 650000},/*Yosemite*/
	{"Cars",       		604, 650000},/*glandle*/
	{"Cars",       		587, 700000},/*euros*/
	{"Cars",       		549, 500000},/*tampa*/
	{"Cars",       		482, 500000},/*burrito*/
	{"Cars",       		543, 600000},/*glader*/
	{"Cars",       		600, 550000},/*picador*/
	{"Cars",       		401, 310000},/*Bravura*/
	{"Cars",       		404, 300000},/*Perennial*/
	{"Cars",       		405, 320000},/*Sentinel*/
	{"Cars",       		410, 320000},/*Manana*/
	{"Cars",       		412, 310000},/*Voodoo*/
	{"Cars",       		413, 480000},/*Pony*/
	{"Cars",       		418, 400000},/*Moonbeam*/
	{"Cars",       		419, 350000},/*Esperanto*/
	{"Cars",       		421, 320000},/*Washington*/
	{"Cars",       		426, 420000},/*Premier*/
	{"Cars",       		436, 410000},/*Previon*/  
	{"Cars",       		439, 830000},/*Stallion*/
	{"Cars",       		445, 310000}, /*Admiral*/
	{"Cars",       		458, 420000},/*Solair*/
	{"Cars",       		466, 300000},/*Glendale*/
	{"Cars",       		467, 1510000},/*Oceanic*/
	{"Cars",       		474, 310000},/*Hermes*/
	{"Cars",       		475, 320000},/*Sabre*/
	{"Cars",       		479, 370000},/*Regina*/
	{"Cars",       		491, 330000},/*Virgo*/
	{"Cars",       		492, 310000},/*Greenwood*/
	{"Cars",       		496, 930000},/*Blista Compact*/
	{"Cars",       		507, 830000},/*Elegant*/
	{"Cars",       		516, 310000},/*Nebula*/
	{"Cars",       		517, 310000},/*Majestic*/
	{"Cars",       		518, 1800000},/*Buccaneer*/
	{"Cars",       		526, 300000},/*Fortune*/
	{"Cars",       		527, 330000},/*Cadrona*/
	{"Cars",       		529, 300000},/*Willard*/
	{"Cars",       		533, 330000},/*Feltzer*/
	{"Cars",       		536, 1180000},/*Blade*/
	{"Cars",       		540, 280000},/*Vincent*/
	{"Cars",       		542, 1090000},/*Clover*/
	{"Cars",       		546, 500000},/*Intruder*/
	{"Cars",       		547, 290000},/*Primo*/
	{"Cars",       		550, 310000},/*Sunrise*/
	{"Cars",       		551, 790000},/*Merit*/
	{"Cars",       		555, 650000},/*Windsor*/
	{"Cars",       		566, 230000},/*Tahoma*/
	{"Cars",       		576, 260000},/*Tornado*/
	{"Cars",       		579, 910000},/*Huntley*/
	{"Cars",       		580, 630000},/*Stafford*/
	{"Cars",       		585, 330000},/*Emperor*/
	{"Cars",       		589, 1410000},/*Club*/
	{"Cars",       		561, 1250000},/*Stratum*/
	{"Cars",       		500, 1210000},/*Mesa*/
	{"Cars",       		442, 310000},/*Romero*/
	{"Cars",       		565, 1800000}, /*Flash*/
	
	{"Sports",    	    522,310000},//nrg
	{"Sports",    	    402,1210000},//buffalo
	{"Sports",    	    603,1800000},//phoenix
	{"Sports",    	    415,40000000},//cheetah
	{"Sports",    	    411,1210000},//infernus
	{"Sports",    	    559,310000},//jester
	{"Sports",    	    541,35000000},//tursimo
	{"Sports",    	    477,630000},//zr-350
	{"Sports",    	    506,1210000},//super gt
	
	{"Rare",    	    434,1210000},//hotknife
	{"Rare",    	    568,1800000},//bandito
	{"Rare",    	    471,310000},//quadbike
	{"Rare",    	    504,35000000},//bloodring banger
	{"Rare",    	    552,630000},//utility van
	{"Rare",    	    535,1210000},//slamvan

	{"Premium",			535, 40000000},/*slamvan*/
	{"Premium",			567, 45000000},/*savana*/
	{"Premium",			434, 35000000},/*hotknife*/
	{"Premium",			453, 30000000},/*camper*/
	{"Premium",			603, 50000000},/*phonex*/
	{"Premium",			560, 45000000},/*sulthan*/
	{"Premium",			602, 45000000},/*alpha*/
	{"Premium",			477, 30000000},/*zr-350*/
	{"Premium",			558, 10000000},/*uranus*/
	{"Premium",			480, 100000000}/*comet*/
};
```

## Fuel rate: 100 to 150
    - if fuel rate is 150, then to fill 51l fuel i need to spend 7650
## Self Repair Rate: 10k
## repair kit at mechanic: 12k
## Valet service: 4k
## OverSpeed fine: 100 to 300

## Jobs

- Pizzaman 	
- Trucker     	
- Fisherman   
- Bodyguard   
- Arms Dealer  
- Miner          
- Taxi Driver    
- Drug Dealer    
- Lawyer        
- Detective      
- Garbage Collector 
- Farmer          
- ConstructionWorker 
- Thief           
- FuelWorker 

in this almost jobs are forgetted by players
any in jobs its job paycheck are dynamic(can change by admins)

dynamic job salary jobs: miner, fuel job, trucker, garbage, fishing, meatchop(side job), pizza delivery, farmer, construction
### job salary calculations
 - miner: current rate: 3100
    - normal rock:minerrate+random(100)+10
    - medium rock:minerrate+random(100)+50
    - Musgravite rock:minerrate+random(100)+75
    - gold:minerrate+random(100)+400
    - diamond:minerrate+random(100)+700
 - fueljob: current: 20
    - one tank have 600l. so rate is fuelrate * filled fuel(20*600)
 - trucker: current: 2700
    - (joblevel*2)+random(50)+delivered product quantity.
 - garbage: current: 1000
    - RateGarbage+random(2500)
 - fishing: current: 120
    - (FishAmount * RateFishing) + random(100); note:fishamount will be from 10 to 150
 - meatchop: current: 1500
    - big meat: RateChop + random(200) + 50
    - averate meat: RateChop + random(100)
 - pizza delivery: current: 1000
    - RatePizza + random(500)
    - Tip: 430 + random(30)
 - farmer: current: 300
    - have 24 points. each point give "RateFarmer"
    - 5th point give RateFarmer + 250
    - 10th point give RateFarmer + 500
    - 20th point give RateFarmer + 800
    - 24th point give RateFarmer + Random(200, 300) (to check: #define Random(%0,%1)   (random((%1) - (%0)) + (%0)))
    - on crops delevery: 
        - if crops is low quality, salary is: finalamount/2
        - if crop is second quality, salary is: finalamount/2 + random(800)
        - if crop is export quality, salary is: finalamount+(finalamount/2) and tip: Random(1000, 1500)
        - if crop is minimum quality, salary is: finalamount
 - construction: current: 500
    - RateConstruction + random(1500)

## Diamond current Rate per unit: 1200
## Gold current rate per unit: 950

Note: i thing rate of diamond and gold need to update to preserve its value

## Faction Salaries
    - Police:
        0: TRAINEE (10000)
        1: POLICE CONSTABLE (PC) (15000)
        2: HEAD CONSTABLE (HC) (20000)
        3: ASSISTANT SUB-INSPECTOR (ASI) (25000)
        4: SUB-INSPECTOR (SI) (30000)
        5: ASP (40000)
        6: SP (50000)
        7: DIG (60000)
        8: IG (80000)
        9: ADGP (90000)
        10: DGP (100000)
    - Medical:
        0: MEDICAL INTERN (15000)
        1: NURSE (20000)
        2: CONSULTENT DOCTOR (30000)
        3: NEUROLOGIST (40000)
        4: SENIOR DOCTOR (60000)
        5: SPECIALIST SURGEON (80000)
        6: CHIEF DOCTOR (100000)
    - mechanic:
        0: Trainee Mechanic (10000)
        1: Junior Mechanic (15000)
        2: General Mechanic (20000)
        3: Senior Mechanic (40000)
        4: Manager (80000)
        5: C.E.O (100000)
    - Government:
        0: Driver (20000)
        1: Bodyguard (35000)
        2: City Councillor (50000)
        3: City Department Head (70000)
        4: Vice-Mayor (125000)
        5: Mayor (250000)

Note: Faction salary also need to update

## lottery jackpot: random(20000) + 10000
## business entry fee: 0 to 350

## Currently i implemented a global stock system for meatchop, farmers & fishing
 - farmers: their is a required stock of 850 to export. filled stock will export each hour(ig time). it stock if finished then no one can do farmer then.
 - same for meatchop and fishing



///////////////////////////////////////////////////////////////////////////////////////////////////

# Balanced things

1. Rechage plan updated
2. delership vehicles rate updated
3. spawn cash and refund cash updated
4. business price limit updated

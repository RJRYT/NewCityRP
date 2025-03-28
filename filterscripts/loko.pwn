#define MAX_PLAYERS 100

new Text:Background;
new Text:InventoryGrid[20][10];
new Text:Title;
new Text:Border;
new Text:Highlight;


public OnGameModeInit()
{
    // Background (Improved transparency and smoothness)
    Background = TextDrawCreate(95.0, 45.0, " ");
    TextDrawLetterSize(Background, 0.4, 3.5);
    TextDrawTextSize(Background, 660.0, 460.0);
    TextDrawColor(Background, 0x660000AA); // Darker red, smoother transparency
    TextDrawUseBox(Background, 1);
    TextDrawShowForAll(Background);

    // Border
    Border = TextDrawCreate(95.0, 45.0, " ");
    TextDrawLetterSize(Border, 0.4, 3.5);
    TextDrawTextSize(Border, 660.0, 460.0);
    TextDrawColor(Border, 0xFF0000FF); // Solid red border
    TextDrawUseBox(Border, 1);
    TextDrawShowForAll(Border);

    // Title
    Title = TextDrawCreate(320.0, 60.0, "~h~~y~INVENTORY");
    TextDrawLetterSize(Title, 0.8, 2.0);
    TextDrawColor(Title, 0xFFFF00FF);
    TextDrawSetOutline(Title, 2);
    TextDrawShowForAll(Title);

    // Highlight Effect
    Highlight = TextDrawCreate(105.0, 85.0, " ");
    TextDrawLetterSize(Highlight, 0.3, 1.0);
    TextDrawTextSize(Highlight, 30.0, 34.0);
    TextDrawColor(Highlight, 0xFFFFFF66); // Light white highlight
    TextDrawUseBox(Highlight, 1);
    TextDrawShowForAll(Highlight);

    // Inventory Grid (20x10) with Improved Visibility
    for (new x = 0; x < 20; x++)
    {
        for (new y = 0; y < 10; y++)
        {
            InventoryGrid[x][y] = TextDrawCreate(110.0 + (x * 30.0), 90.0 + (y * 35.0), "");
            TextDrawLetterSize(InventoryGrid[x][y], 0.3, 1.0);
            TextDrawTextSize(InventoryGrid[x][y], 28.0, 32.0);
            TextDrawColor(InventoryGrid[x][y], 0xDDDDDDCC); // Slightly transparent gray
            TextDrawUseBox(InventoryGrid[x][y], 1);
            TextDrawShowForAll(InventoryGrid[x][y]);
        }
    }
    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
	if(!strcmp(cmdtext, "/tdtest", true))
	{
        for (new x = 0; x < 20; x++)
    {
        for (new y = 0; y < 10; y++)
        {
            InventoryGrid[x][y] = TextDrawCreate(110.0 + (x * 30.0), 90.0 + (y * 35.0), "");
            TextDrawLetterSize(InventoryGrid[x][y], 0.3, 1.0);
            TextDrawTextSize(InventoryGrid[x][y], 28.0, 32.0);
            TextDrawColor(InventoryGrid[x][y], 0xDDDDDDCC); // Slightly transparent gray
            TextDrawUseBox(InventoryGrid[x][y], 1);
            TextDrawShowForAll(InventoryGrid[x][y]);
        }
    
    }
}
}
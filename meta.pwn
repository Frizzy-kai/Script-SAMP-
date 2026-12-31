by meta

#include <a_samp>

#define NEEDS_COUNT 3

new PlayerText:NeedsBack[MAX_PLAYERS][3];
new PlayerText:NeedsLabel[MAX_PLAYERS][3];
new PlayerText:NeedsFill[MAX_PLAYERS][3];

new NeedsValue[MAX_PLAYERS][3];

stock CreateNeedsHUD(playerid)
{
    new Float:y = 150.0;

    for(new i = 0; i < 3; i++)
    {
        NeedsValue[playerid][i] = 100;

        NeedsBack[playerid][i] =
            CreatePlayerTextDraw(playerid, 18.0, y, "_");

        PlayerTextDrawFont(playerid, NeedsBack[playerid][i], 1);
        PlayerTextDrawUseBox(playerid, NeedsBack[playerid][i], 1);
        PlayerTextDrawLetterSize(playerid, NeedsBack[playerid][i], 0.0, 2.0);
        PlayerTextDrawBoxColor(playerid, NeedsBack[playerid][i], 0x101827DD);
        PlayerTextDrawTextSize(playerid, NeedsBack[playerid][i], 190.0, 0.0);
        PlayerTextDrawShow(playerid, NeedsBack[playerid][i]);

        new name[16];

        if(i == 0) name = "Makan";
        if(i == 1) name = "Minum";
        if(i == 2) name = "Stress";

        NeedsLabel[playerid][i] =
            CreatePlayerTextDraw(playerid, 29.0, y + 2.0, name);

        PlayerTextDrawFont(playerid, NeedsLabel[playerid][i], 1);
        PlayerTextDrawLetterSize(playerid, NeedsLabel[playerid][i], 0.16, 0.75);
        PlayerTextDrawColor(playerid, NeedsLabel[playerid][i], 0xFFFFFFFF);
        PlayerTextDrawSetOutline(playerid, NeedsLabel[playerid][i], 1);
        PlayerTextDrawShow(playerid, NeedsLabel[playerid][i]);

        NeedsFill[playerid][i] =
            CreatePlayerTextDraw(playerid, 54.0, y + 15.0, "_");

        PlayerTextDrawFont(playerid, NeedsFill[playerid][i], 1);
        PlayerTextDrawUseBox(playerid, NeedsFill[playerid][i], 1);
        PlayerTextDrawLetterSize(playerid, NeedsFill[playerid][i], 0.0, 0.55);

        if(i == 0)
            PlayerTextDrawBoxColor(playerid, NeedsFill[playerid][i], 0x45D46AFF);
        else if(i == 1)
            PlayerTextDrawBoxColor(playerid, NeedsFill[playerid][i], 0x299BEFFF);
        else
            PlayerTextDrawBoxColor(playerid, NeedsFill[playerid][i], 0xF04455FF);

        PlayerTextDrawTextSize(playerid, NeedsFill[playerid][i], 179.0, 0.0);
        PlayerTextDrawShow(playerid, NeedsFill[playerid][i]);

        y += 43.0;
    }
    return 1;
}

stock SetNeedsHUD(playerid, food, water, stress)
{
    new values[3];

    values[0] = food;
    values[1] = water
    values[2] = stress;

for(new i = 0; i < 3 ; i++)
}
  if(values[i] <0) values[i] = 0;
  if(values[i] >100) values[i] = 100;

  NeedsValue[playerid][i] = values[i];

  PlayerTextDrawShow(
    playerid,
    NeedsFill[playerid][i],
    54.0 + (125.0*values[i] / 100.0),
    0.0
  );

  PlayerTextDrawShow(playerid,
NeedsFill[playerid][i]);
  {
    return 1;
  }

public OnPlayerConnect(playerid)
{
    CreateNeedsHUD(playerid);
    SetNeedsHUD(playerid, 100, 100, 0);
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    for(new i = 0; i < 3; i++)
}
  PlayerText new values[3];

    values[0] = food;
    values[1] = water;
    values[2] = stress;

    for(new i = 0; i < 3; i++)
    {
        if(values[i] < 0) values[i] = 0;
        if(values[i] > 100) values[i] = 100;

        NeedsValue[playerid][i] = values[i];

        PlayerTextDrawTextSize(
            playerid,
            NeedsFill[playerid][i],
            54.0 + (125.0 * values[i] / 100.0),
            0.0
        );

        PlayerTextDrawShow(playerid, NeedsFill[playerid][i]);
    }
    return 1;
}

public OnPlayerConnect(playerid)
{
    CreateNeedsHUD(playerid);
    SetNeedsHUD(playerid, 100, 100, 0);
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    for(new i = 0; i < 3; i++)
    {
        PlayerTextDrawDestroy(playerid, NeedsBack[playerid][i]);
        PlayerTextDrawDestroy(playerid, NeedsLabel[playerid][i]);
        PlayerTextDrawDestroy(playerid, NeedsFill[playerid][i]);
    }
    return 1;
} new values[3];

    values[0] = food;
    values[1] = water;
    values[2] = stress;

    for(new i = 0; i < 3; i++)
    {
        if(values[i] < 0) values[i] = 0;
        if(values[i] > 100) values[i] = 100;

        NeedsValue[playerid][i] = values[i];

        PlayerTextDrawTextSize(
            playerid,
            NeedsFill[playerid][i],
            54.0 + (125.0 * values[i] / 100.0),
            0.0
        );

        PlayerTextDrawShow(playerid, NeedsFill[playerid][i]);
    }
    return 1;
}

public OnPlayerConnect(playerid)
{
    CreateNeedsHUD(playerid);
    SetNeedsHUD(playerid, 100, 100, 0);
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    for(new i = 0; i < 3; i++)
    {
        PlayerTextDrawDestroy(playerid, NeedsBack[playerid][i]);
        PlayerTextDrawDestroy(playerid, NeedsLabel[playerid][i]);
        PlayerTextDrawDestroy(playerid, NeedsFill[playerid][i]);
    }
    return 1;
} new values[3];

    values[0] = food;
    values[1] = water;
    values[2] = stress;

    for(new i = 0; i < 3; i++)
    {
        if(values[i] < 0) values[i] = 0;
        if(values[i] > 100) values[i] = 100;

        NeedsValue[playerid][i] = values[i];

        PlayerTextDrawTextSize(
            playerid,
            NeedsFill[playerid][i],
            54.0 + (125.0 * values[i] / 100.0),
            0.0
        );

        PlayerTextDrawShow(playerid, NeedsFill[playerid][i]);
    }
    return 1;
}

public OnPlayerConnect(playerid)
{
    CreateNeedsHUD(playerid);
    SetNeedsHUD(playerid, 100, 100, 0);
    return 1;
}

public OnPlayerDisconnect(playerid, reason)
{
    for(new i = 0; i < 3; i++)
    {
        PlayerTextDrawDestroy(playerid, NeedsBack[playerid][i]);
        PlayerTextDrawDestroy(playerid, NeedsLabel[playerid][i]);
        PlayerTextDrawDestroy(playerid, NeedsFill[playerid][i]);
    }
    return 1;
}
  PlayerTextDrawDestroy(playerid,
NeedsBack[playerid[i]]);
  PlayerTextDrawDestroy(playerid,
NeedsLabel[playerid][i]);
  PlayerTextDrawDestroy(playerid,
NeedsFill[playerid][i]);
  {
    return 1;
  }
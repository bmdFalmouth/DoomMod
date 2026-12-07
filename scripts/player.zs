class MyPlayer : DoomPlayer
{
    default{
        speed 1;
        Height 64;
        Player.ViewHeight 80;
        Player.StartItem "Pet";
        Player.StartItem "FoodPuch";
        Player.StartItem "Dreamies";
        Player.WeaponSlot 1,"Pet";
        Player.WeaponSlot 2,"FoodPuch";
        Player.WeaponSlot 3,"Dreamies";

        +PLAYERPAWN.MAKEFOOTSTEPS
    }

    override void Tick()
    {
        Super.Tick();
    }
/*
    override void MakeFootsteps()
    {
        let Ground = GetFloorTerrain();
        if (Ground)
            Console.Printf("Terrain: %s", Ground.TerrainName);
        else
            Console.Printf("Terrain: NONE");
        
        Console.Printf("Floor texture: %s", TexMan.GetName(CurSector.GetTexture(Sector.floor)));
        Super.MakeFootsteps();
    }*/

}
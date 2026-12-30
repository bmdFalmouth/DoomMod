
//need to decouple stats away from GameLogic
class GameLogicThinker : Thinker
{
     const CAT_ID=100;
     const CAT_FOOD_ID=200;
     
    //This is around 5 minutes
    //const MaxGameTime=10500;
    int MaxGameTime;
    int currentGameTime;

    const TicksPerSecond=35;

    int numberOfFeeds;
    int numberOfTreats;
    int numberOfPets;
    int numberOfSleeps;

    const MaxGameTimeID="MaxGameTime";

    MyPlayer player;
    Cat cat;
    CatFood catFood;

    override void PostBeginPlay()
    {
        Super.PostBeginPlay();
        //Init();
    }

    void Init()
    {
        MaxGameTime=10500;
        //Read this from the GAMECONSTS
        array<String> gameConstsDataLines;
        // Find a lump named TEXTURES:
        int lumpID = Wads.FindLump("GAMEDATA", 0);
        String gameConstsData= Wads.ReadLump(lumpID);
    
        gameConstsData.Split(gameConstsDataLines,"\n");
        foreach(line : gameConstsDataLines)
        {
            line.StripLeftRight();
            if (line==""){
                continue;
            }

            array<String> dataElements;
            line.Split(dataElements,"=");

            if (dataElements[0]==MaxGameTimeID)
            {
                //Lets split the other side
                array<String> timeElement;
                dataElements[1].Split(timeElement,":");
                int minutes=timeElement[0].ToInt();
                int seconds=timeElement[1].ToInt();

                //we need to validate the above to see if it can be parsed

                MaxGameTime=((minutes*60)+seconds)*TicksPerSecond;
            }
            
        }

        currentGameTime=MaxGameTime;
        numberOfFeeds=0;
        numberOfTreats=0;
        numberOfPets=0;
        numberOfSleeps=0;

        cat=Cat(level.CreateActorIterator(CAT_ID,"Cat").Next());
        if (cat!=null)
        {
            cat.SetInTutorial(false);
        }

        player=MyPlayer(players[consoleplayer].mo);
        if (player!=null)
        {
            player.GiveInventory("FoodPuch", 2);
            player.GiveInventory("Dreamies", 3);
        }

        catFood=CatFood(Level.CreateActorIterator(CAT_FOOD_ID,"CatFood").Next());
    }

    override void Tick()
    {
        Super.Tick();
        currentGameTime--;
        if (currentGameTime==0)
        {
            Exit_Normal(0);
        }
    }

    void SetGameTime(int seconds)
    {
        currentGameTime=TicksPerSecond*seconds;
    }

    void SetCatHunger(int hunger)
    {
        cat.SetHunger(hunger);
    }

    clearscope int GetCurrentTime()
    {
        return currentGameTime;
    }

    static GameLogicThinker GetInstance()
    {
        ThinkerIterator thinkerIter = ThinkerIterator.Create("GameLogicThinker");
        Thinker t=thinkerIter.Next();
        if (t)
            return GameLogicThinker(t);
        
        GameLogicThinker gameLogic=new("GameLogicThinker");
        //gameLogic.Init();
        return gameLogic;
    }

    static clearscope GameLogicThinker GetInstanceReadOnly()
    {
        ThinkerIterator thinkerIter = ThinkerIterator.Create("GameLogicThinker");
        Thinker t=thinkerIter.Next();
        if (t)
            return GameLogicThinker(t);
        
        return null;
    }
}
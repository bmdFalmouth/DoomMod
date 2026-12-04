enum TutorialState
{
	PETS,
    FEED,
    SHAKE_DREAMIES,
    FEED_DREAMIES
}

class TutorialLogicThinker : Thinker
{

    //this class will manage the tutorial state, I don't think the UI System needs to be complex
    //We have a state, associated UI Element, Update and OnCompletion event
    const CAT_FOOD_ID=200;
    const CAT_ID=100;

    MyPlayer player;
    CatFood catFood;
    Cat cat;

    TutorialState currentTutorialState;

    UIEntry petEntry;
    UIEntry foodEntry;
    UIEntry shakeDreamiesEntry;
    UIEntry feedDreamiesEntry;
    UIEntry completeEntry;

    UIEntry currentEntry;

    override void PostBeginPlay()
    {
        Super.PostBeginPlay();

        petEntry=New('UIEntry');
        petEntry.setDisplayString("Get close to the cat, and click left mouse to pet");
        petEntry.setPosition((120,20));

        foodEntry=New('UIEntry');
        foodEntry.setDisplayString("Use the number keys to select food, fill the bowl by movng close and clicking on it");
        foodEntry.setPosition((120,20));

        shakeDreamiesEntry=New('UIEntry');
        shakeDreamiesEntry.setDisplayString("Use the number keys to select dreamies, left click to shake");
        shakeDreamiesEntry.setPosition((120,20));        

        feedDreamiesEntry=New('UIEntry');
        feedDreamiesEntry.setDisplayString("Use the number keys to select dreamies, move close to the cat and right click to feed");
        feedDreamiesEntry.setPosition((120,20)); 

        completeEntry=New('UIEntry');
        completeEntry.setDisplayString("Completed Tutorial");
        completeEntry.setPosition((120,20));

        currentEntry=petEntry;


        currentTutorialState=PETS;
    }

    clearscope UIEntry GetCurrentTutorialEntry()
    {
        return currentEntry;
    }

    void Init()
    {
        //grab all the variables to enable the thinker to do its work
        catFood=CatFood(Level.CreateActorIterator(CAT_FOOD_ID,"CatFood").Next());
        if (catFood!=null)
        {
            catFood.Fill();
            catFood.SetAmount(10);
            console.printf("Tutorial - Found Cat Food");
        }
        cat=Cat(level.CreateActorIterator(CAT_ID,"Cat").Next());
        if (cat!=null)
        {
            console.printf("Tutorial - Found Cat");
            cat.SetInTutorial(true);
        }
        player=MyPlayer(players[consoleplayer].mo);
        if (player!=null)
        {
            player.ClearInventory();
            //player.GiveInventory("Dreamies",1);
            //player.GiveInventory("FoodPuch",1);
            player.GiveInventory("Pet",1);
            
            console.printf("Tutorial - Found Player");
        }

    }

    override void Tick()
    {
        Super.Tick();
        switch(currentTutorialState)
        {
            case PETS:
            {
                onPets();
                break;
            }
            case FEED:
            {
                onFeed();
                break;
            }
            case SHAKE_DREAMIES:
            {
                onShakeDreamies();
                break;
            }
            case FEED_DREAMIES:
            {
                onFeedDreamies();
                break;
            }
        }
    }

    void onPets()
    {
        if (StatsStoreThinker.GetInstanceReadOnly().GetPetsStat() > 3)
        {
            completePetTheCat();
        }
    }

    void onFeed()
    {
        if (StatsStoreThinker.GetInstanceReadOnly().GetFeedsStat() > 3)
        {
            completeFeedTheCat();
        }  
    }

    void onShakeDreamies()
    {
        if (StatsStoreThinker.GetInstanceReadOnly().GetShakeStat() > 3)
        {
            completeShakeDreamies();
        } 
    }

    void onFeedDreamies()
    {
        if (StatsStoreThinker.GetInstanceReadOnly().GetTreatStat() > 3)
        {
            competeTutorial();
        } 
    }


    void completePetTheCat()
    {
        //give food to player
        player.GiveInventory("FoodPuch", 1);
        cat.SetHunger(10);
        currentTutorialState=FEED;
        StatsStoreThinker.GetInstance().Init();
        currentEntry=foodEntry;
        
    }

    void completeFeedTheCat()
    {
        player.GiveInventory("Dreamies",1);
        cat.SetHunger(100);
        currentTutorialState=SHAKE_DREAMIES;
        StatsStoreThinker.GetInstance().Init();
        currentEntry=shakeDreamiesEntry;
    }

    void completeShakeDreamies()
    {
        currentTutorialState=FEED_DREAMIES;
        StatsStoreThinker.GetInstance().Init();
        currentEntry=feedDreamiesEntry;       
    }

    void competeTutorial()
    {
        Exit_Normal(0);
    }

    static TutorialLogicThinker GetInstance()
    {
        ThinkerIterator thinkerIter = ThinkerIterator.Create("TutorialLogicThinker");
        Thinker t=thinkerIter.Next();
        if (t)
            return TutorialLogicThinker(t);
        
        TutorialLogicThinker tutorialLogic=new("TutorialLogicThinker");
        return tutorialLogic;
    }

    static clearscope TutorialLogicThinker GetInstanceReadOnly()
    {
        ThinkerIterator thinkerIter = ThinkerIterator.Create("TutorialLogicThinker");
        Thinker t=thinkerIter.Next();
        if (t)
            return TutorialLogicThinker(t);
        
        return null;
    }
}
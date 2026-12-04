class StatsStoreThinker : Thinker
{
    int numberOfFeeds;
    int numberOfTreats;
    int numberOfPets;
    int numberOfSleeps;
    int numberOfShakes;
    
    void Init()
    {
        numberOfFeeds=0;
        numberOfTreats=0;
        numberOfPets=0;
        numberOfSleeps=0;
        numberOfShakes=0;
    }   

    void IncreaseFeedStat()
    {
        numberOfFeeds++;
    }

    void IncreaseTreatStat()
    {
        numberOfTreats++;
    }

    void IncreasePetsStat()
    {
        numberOfPets++;
    }

    void IncreaseSleepsStat()
    {
        numberOfSleeps++;
    }

    void IncreaseShakeStat()
    {
        numberOfShakes++;
    }

    clearscope String GetStats()
    {
        return String.Format("Sleeps : %d\nTreats : %d\nPets : %d\nFeeds :%d",numberOfSleeps,numberOfTreats,numberOfPets,numberOfFeeds);
    }

    clearscope int GetSleepsStat()
    {
        return numberOfSleeps;
    }

    clearscope int GetTreatStat()
    {
        return numberOfTreats;
    }

    clearscope int GetPetsStat()
    {
        return numberOfPets;
    }

    clearscope int GetFeedsStat()
    {
        return numberOfFeeds;
    }

    clearscope int GetShakeStat()
    {
        return numberOfShakes;
    }

    static StatsStoreThinker GetInstance()
    {
        ThinkerIterator thinkerIter = ThinkerIterator.Create("StatsStoreThinker");
        Thinker t=thinkerIter.Next();
        if (t)
            return StatsStoreThinker(t);
        
        StatsStoreThinker stats=new("StatsStoreThinker");
        //gameLogic.Init();
        return stats;
    }

    static clearscope StatsStoreThinker GetInstanceReadOnly()
    {
        ThinkerIterator thinkerIter = ThinkerIterator.Create("StatsStoreThinker");
        Thinker t=thinkerIter.Next();
        if (t)
            return StatsStoreThinker(t);
        
        return null;
    }    
}
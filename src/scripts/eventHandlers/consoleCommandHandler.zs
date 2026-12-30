class ConsoleCommandHandler : EventHandler
{
    override void NetworkProcess(ConsoleEvent e)
    {
        if (!debug_mode)
            return;

        GameLogicThinker gameLogic = GameLogicThinker.GetInstance();

        if (e.Name ~== "set_time")
        {
            gameLogic.SetGameTime(e.Args[0]);
        }

        if (e.Name ~== "set_cat_hunger")
        {
            gameLogic.SetCatHunger(e.Args[0]);
        }
    }
}
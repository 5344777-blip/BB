class CBreakNQ100_Config : public CConfig
{
   public: CBreakNQ100_Config();
};


CBreakNQ100_Config::CBreakNQ100_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 40;

   _saveParam.SLBB1 = 100;
   _saveParam.SLBB2 = 50;

   _saveParam.SL_filters = 100;
   _saveParam.TP_filters = 220;// t3 260 ?

//take s100 - t190 1 k 1 meanTake meanStop
//t2 100 220 1.1 k 1
//t3 100 - 260 20% 1.2 k 1


   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;

   _saveParam.bar1_break = 10;
   _saveParam.bar2_break = 20;
   _saveParam.bar3_break = 20;
   _saveParam.bar4_break = 20;
   _saveParam.MA240_break = 300;

   _saveParam.BorderHighFromLevel = 80;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 280;
   _saveParam.SL_trade = 60;//???60
   _saveParam.TP_trade = 900;
   
//   //Trailing
   _saveParam.trVal_1 = 800;
   _saveParam.trTake_1 = 160;
   
   _saveParam.trVal_2 = 0;
   _saveParam.trTake_2 = 600;
   
   _saveParam.trVal_3 = 20;
   _saveParam.trTake_3 = 50;
   
   _saveParam.trVal_4 = 600;
   _saveParam.trTake_4 = 50;
   
   _saveParam.trVal_5 = 600;
   _saveParam.trTake_5 = 800; 
}

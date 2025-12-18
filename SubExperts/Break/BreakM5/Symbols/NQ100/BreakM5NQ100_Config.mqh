class CBreakM5NQ100_Config : public CConfig
{
   public: CBreakM5NQ100_Config();
};


CBreakM5NQ100_Config::CBreakM5NQ100_Config()
{

// TEST
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 40;

   _saveParam.SLBB1 = 100;
   _saveParam.SLBB2 = 50;

   _saveParam.SL_filters = 80;
   _saveParam.TP_filters = 300;//

   _saveParam.timeTradeFinish = 18;
   _saveParam.timeTradeFinishFriday = 17;
   _saveParam.timeTradeStart = 0;

   _saveParam.bar1_break = 10;
   _saveParam.bar2_break = 20;
   _saveParam.bar3_break = 20;
   _saveParam.bar4_break = 20;
   _saveParam.MA240_break = 300;

   _saveParam.BorderHighFromLevel = 250;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 280;
   _saveParam.SL_trade = 120;
   _saveParam.TP_trade = 1000;

// TRADE

//   _saveParam.BarSize = -500;
//   _saveParam.TakeClose = 40;
//
//   _saveParam.SLBB1 = 100;
//   _saveParam.SLBB2 = 50;
//
//   _saveParam.SL_filters = 80;
//   _saveParam.TP_filters = 300;//
//
//   _saveParam.timeTradeFinish = test1;
//   _saveParam.timeTradeFinishFriday = 23;
//   _saveParam.timeTradeStart = test2;
//
//   _saveParam.bar1_break = 10;
//   _saveParam.bar2_break = 20;
//   _saveParam.bar3_break = 20;
//   _saveParam.bar4_break = 20;
//   _saveParam.MA240_break = 300;
//
//   _saveParam.BorderHighFromLevel = 120;
//   _saveParam.BorderLowFromLevel = 10;
//
//   _saveParam.SL_Border = 280;
//   _saveParam.SL_trade = 60;
//   _saveParam.TP_trade = 900;

   //Trailing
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
class CBreakM5BTCUSD_Config : public CConfig
{
   public: CBreakM5BTCUSD_Config();
};


CBreakM5BTCUSD_Config::CBreakM5BTCUSD_Config()
{
// META_A
   _saveParam.BarSize = -500;//100 Hard sharp 10
   _saveParam.TakeClose = 35;

   _saveParam.SLBB1 = 100;
   _saveParam.SLBB2 = 80;

   _saveParam.SL_filters = 80;
   _saveParam.TP_filters = 220;

   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;

   _saveParam.bar1_break = 10;
   _saveParam.bar2_break = 20;//40
   _saveParam.bar3_break = 20;//60
   _saveParam.bar4_break = 20;//80
   _saveParam.MA240_break = 300;//0

   _saveParam.BorderHighFromLevel = 110;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 280;
   _saveParam.TP_trade = 1400;
   _saveParam.SL_trade = 100;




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
   
//   _saveParam.BarSize = 40;//100 Hard sharp 10
//   _saveParam.TakeClose = 35;
//
//   _saveParam.SLBB1 = 100;
//   _saveParam.SLBB2 = 80;
//
//   _saveParam.SL_filters = 80;
//   _saveParam.TP_filters = 300;
//   
//   _saveParam.timeTradeFinish = 23;
//   _saveParam.timeTradeFinishFriday = 18;
//   _saveParam.timeTradeStart = 0;
//
//   _saveParam.bar1_break = 80;
//   _saveParam.bar2_break = 140;
//   _saveParam.bar3_break = 60;
//   _saveParam.bar4_break = 80;
//   _saveParam.MA240_break = -50;//0
//
//   _saveParam.BorderHighFromLevel = 400;
//   _saveParam.BorderLowFromLevel = 10;
//   
//   _saveParam.SL_Border = 280;
//   _saveParam.TP_trade = 1400;
//   _saveParam.SL_trade = 100;
}

class CBreakM5GBPUSD_Config : public CConfig
{
   public: CBreakM5GBPUSD_Config();
};


CBreakM5GBPUSD_Config::CBreakM5GBPUSD_Config()
{
// now work !!!
   _saveParam.BarSize = 60;
   _saveParam.TakeClose = 35;

   _saveParam.SLBB1 = 80;
   _saveParam.SLBB2 = 0;

   _saveParam.SL_filters = 140;//+
   _saveParam.TP_filters = 250;

   _saveParam.timeTradeFinish = 21;
   _saveParam.timeTradeFinishFriday = 16;//+++
   _saveParam.timeTradeStart = 8;

   _saveParam.bar1_break = 160;//40
   _saveParam.bar2_break = 160;//150
   _saveParam.bar3_break = 320;//320
   _saveParam.bar4_break = 500;//500
   _saveParam.MA240_break = -20;//+

   _saveParam.BorderHighFromLevel = 300;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 280;
   _saveParam.SL_trade = 140;
   _saveParam.TP_trade = 1200;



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
//   _saveParam.TPBB = 300;
//   
//   _saveParam.SLTouchBB = 0;
//   _saveParam.SLTouch34 = -200;
//   _saveParam.SLGreen = 120;
//
//   _saveParam.SL_filters = 80;
//   _saveParam.TP_filters = 150;
//   
//   _saveParam.timeTradeFinish = 17;
//   _saveParam.timeTradeFinishFriday = 23;
//   _saveParam.timeTradeStart = 1;
//
//   _saveParam.bar1_break = 80;
//   _saveParam.bar2_break = 160;
//   _saveParam.bar3_break = 360;
//   _saveParam.bar4_break = 280;
//   _saveParam.MA240_break = -150;
//
//   _saveParam.SL_Border = 350;
//   _saveParam.TP_trade = 1400;
//   _saveParam.SL_trade = 60;
}

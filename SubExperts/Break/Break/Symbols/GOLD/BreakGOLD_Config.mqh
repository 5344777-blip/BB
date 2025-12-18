class CBreakGOLD_Config : public CConfig
{
   public: CBreakGOLD_Config();
};


CBreakGOLD_Config::CBreakGOLD_Config()
{
//5+ ballov /sharp 5
//2011.3+

   if(InpWhichPrintOrModel == _MODEL_FIL)
   {
   _saveParam.BarSize = 40;
   _saveParam.TakeClose = 30;

   _saveParam.SLBB1 = 160;
   _saveParam.SLBB2 = 40;
   _saveParam.SLTouch_1 = 150;
   _saveParam.SLTouch_2 = -70;
   
   _saveParam.TP_filters = 350;
   _saveParam.SL_filters = 200;

   _saveParam.timeTradeFinish = 14;
   _saveParam.timeTradeFinishFriday = 18;
   _saveParam.timeTradeStart = 0;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.bar1_break = 10;
   _saveParam.bar2_break = 250;
   _saveParam.bar3_break = 350;
   _saveParam.bar4_break = 1100;
   _saveParam.MA240_break = -100;

   _saveParam.BorderHighFromLevel = 450;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 260;
   _saveParam.TP_trade = 2100;
   _saveParam.SL_trade = 200;
   }

// TEST
   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 50;

   _saveParam.SLBB1 = 200;
   _saveParam.SLBB2 = 100;
   _saveParam.SLTouch_1 = 500;
   _saveParam.SLTouch_2 = 500;
   
   _saveParam.SL_filters = 160;
   _saveParam.TP_filters = 250;//250-160 : 380 - 410 50.5%

   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.bar1_break = 10;
   _saveParam.bar2_break = 20;
   _saveParam.bar3_break = 20;
   _saveParam.bar4_break = 20;
   _saveParam.MA240_break = 300;

   _saveParam.BorderHighFromLevel = 125;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 300;
   }

//   //Trailing
   _saveParam.trVal_1 = 80000;
   _saveParam.trTake_1 = 160;
   
   _saveParam.trVal_2 = 1000;
   _saveParam.trTake_2 = 600;
   
   _saveParam.trVal_3 = 11120;
   _saveParam.trTake_3 = 50;
   
   _saveParam.trVal_4 = 111600;
   _saveParam.trTake_4 = 50;
   
   _saveParam.trVal_5 = 111600;
   _saveParam.trTake_5 = 800;
}

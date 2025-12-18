class CBreakGBPUSD_Config : public CConfig
{
   public: CBreakGBPUSD_Config();
};


CBreakGBPUSD_Config::CBreakGBPUSD_Config()
{
//TRADE 4 balla
//2012+
   if(InpWhichPrintOrModel == _MODEL_FIL)
   {
   _saveParam.BarSize = 40;
   _saveParam.TakeClose = 35;

   _saveParam.SLBB1 = 120;
   _saveParam.SLBB2 = 20;
   _saveParam.SLTouch_1 = 150;
   _saveParam.SLTouch_2 = -70;

   _saveParam.TP_filters = 400;
   _saveParam.SL_filters = 200;

   _saveParam.timeTradeFinish = 17;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 10;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.bar1_break = 80;
   _saveParam.bar2_break = 100;
   _saveParam.bar3_break = 550;
   _saveParam.bar4_break = 550;
   _saveParam.MA240_break = 150;
   _saveParam.BorderHighFromLevel = 500;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 1200;
   _saveParam.SL_trade = 200;
   }

   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 50;

   _saveParam.SLBB1 = 150;
   _saveParam.SLBB2 = 50;
   _saveParam.SLTouch_1 = 500;
   _saveParam.SLTouch_2 = 500;

   _saveParam.TP_filters = 250;
   _saveParam.SL_filters = 150;// 46% 150-150
   _saveParam.SL_Border = 350;

   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.bar1_break = 10;
   _saveParam.bar2_break = 20;
   _saveParam.bar3_break = 20;
   _saveParam.bar4_break = 20;
   _saveParam.MA240_break = 500;

   _saveParam.BorderHighFromLevel = 125;
   _saveParam.BorderLowFromLevel = 10;
   }

//   //Trailing
   _saveParam.trVal_1 = 80000;
   _saveParam.trTake_1 = 160;
   
   _saveParam.trVal_2 = 10000;
   _saveParam.trTake_2 = 600;
   
   _saveParam.trVal_3 = 11120;
   _saveParam.trTake_3 = 50;
   
   _saveParam.trVal_4 = 111600;
   _saveParam.trTake_4 = 50;
   
   _saveParam.trVal_5 = 111600;
   _saveParam.trTake_5 = 800;

   _saveParam.trVal_6 = 111600;
   _saveParam.trTake_6 = 800;
}

class CBreakEURUSD_Config : public CConfig
{
   public: CBreakEURUSD_Config();
};


CBreakEURUSD_Config::CBreakEURUSD_Config()
{
// TEST bug history
   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
   _saveParam.BarSize = -400;
   _saveParam.TakeClose = 40;

   _saveParam.SLBB1 = 150;
   _saveParam.SLBB2 = 50;

   _saveParam.TP_filters = 300;
   _saveParam.SL_filters = 180;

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

   _saveParam.SL_Border = 350;
   }

// TRADE
   if(InpWhichPrintOrModel == _MODEL_FIL)
   {
   _saveParam.BarSize = -400;
   _saveParam.TakeClose = 40;

   _saveParam.SLBB1 = 150;
   _saveParam.SLBB2 = 50;

   _saveParam.TP_filters = 300;
   _saveParam.SL_filters = 180;

   _saveParam.timeTradeFinish = 19;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 4;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;
   
   _saveParam.bar1_break = 120;
   _saveParam.bar2_break = 360;
   _saveParam.bar3_break = 400;
   _saveParam.bar4_break = 360;
   _saveParam.MA240_break = 300;

   _saveParam.BorderHighFromLevel = 400;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 1600;
   _saveParam.SL_trade = 0;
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

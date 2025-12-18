class CBreakUSDJPY_Config : public CConfig
{
   public: CBreakUSDJPY_Config();
};


CBreakUSDJPY_Config::CBreakUSDJPY_Config()
{
// 5- ballov
//2016.3 // bag history!!! 2014-2015 start ?

   if(InpWhichPrintOrModel == _MODEL_FIL)
   {
   _saveParam.BarSize = 40;
   _saveParam.TakeClose = 45;

   _saveParam.SL_filters = 200;
   _saveParam.TP_filters = 400;

   _saveParam.SLBB1 = 200;
   _saveParam.SLBB2 = 120;
   _saveParam.SLTouch_1 = 500;
   _saveParam.SLTouch_2 = 500;

   _saveParam.timeTradeFinish = 21;
   _saveParam.timeTradeFinishFriday = 17;
   _saveParam.timeTradeStart = 2;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.bar1_break = 25;
   _saveParam.bar2_break = 90;
   _saveParam.bar3_break = 240;
   _saveParam.bar4_break = 240;

   _saveParam.MA240_break = 200;
   _saveParam.BorderHighFromLevel = 320;
   _saveParam.BorderLowFromLevel = 20;

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 1300;
   _saveParam.SL_trade = 220;
   }

   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 50;

   _saveParam.SL_filters = 200;
   _saveParam.TP_filters = 280;

   _saveParam.SLBB1 = 200;
   _saveParam.SLBB2 = 100;
   _saveParam.SLTouch_1 = 500;
   _saveParam.SLTouch_2 = 500;
   
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.bar1_break = 10;
   _saveParam.bar2_break = 10;
   _saveParam.bar3_break = 20;
   _saveParam.bar4_break = 20;
   _saveParam.MA240_break = 500;

   _saveParam.BorderHighFromLevel = 125;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 350;
   }

   //Trailing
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
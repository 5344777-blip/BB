class CBBBTCUSD_Config : public CConfig
{
   public: CBBBTCUSD_Config();
};


CBBBTCUSD_Config::CBBBTCUSD_Config()
{
// BTC
//5 ballov /sharp 6
//2019.3+

   if(InpWhichPrintOrModel == _MODEL_FIL)
   {
   _saveParam.BarSize = 0;//-60
   _saveParam.TakeClose = 40;

   _saveParam.SLBB1 = 160;
   _saveParam.SLBB2 = 80;
   _saveParam.SLTouch_1 = 150;
   _saveParam.SLTouch_2 = -70;

   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 18;//18
   _saveParam.timeTradeStart = 1;//1
   _saveParam.ATR_Weekend = 6;
   _saveParam.ATR_Summer = 6;

   _saveParam.bar1_break = 10;//15
   _saveParam.bar2_break = 80;//80
   _saveParam.bar3_break = 220;//220
   _saveParam.bar4_break = 250;//250
   _saveParam.MA240_break = 50;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;

   _saveParam.SL_Border = 300;
   _saveParam.TP_trade = 1800;
   _saveParam.SL_trade = 180;//+

//   //Trailing
//   _saveParam.trVal_1 = 600;//+
//   _saveParam.trTake_1 = 200;
//
//   _saveParam.trVal_2 = 0;
//   _saveParam.trTake_2 = 600;
//
//   _saveParam.trVal_3 = 20;
//   _saveParam.trTake_3 = 50;
//
//   _saveParam.trVal_4 = 900;
//   _saveParam.trTake_4 = 100;
//
//   _saveParam.trVal_5 = 1000;//++
//   _saveParam.trTake_5 = 1400;
//
//   _saveParam.trVal_6 = 1.9;//++
//   _saveParam.trTake_6 = 25;
   }

// BTC ML + META
   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 200;
   
   _saveParam.SL_filters = 200;
   _saveParam.TP_filters = 0.23;

   _saveParam.SL_trade = 200;
   _saveParam.TP_trade = 1000;
   
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 17;
   _saveParam.timeTradeStart = 1;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 320;
   _saveParam.TP_trade = 4000;
   _saveParam.SL_trade = 200;
   }
}

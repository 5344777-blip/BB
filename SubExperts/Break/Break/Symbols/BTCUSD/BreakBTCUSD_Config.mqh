class CBreakBTCUSD_Config : public CConfig
{
   public: CBreakBTCUSD_Config();
};


CBreakBTCUSD_Config::CBreakBTCUSD_Config()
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

   _saveParam.BorderHighFromLevel = 200;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 300;
   _saveParam.TP_trade = 1800;
   _saveParam.SL_trade = 180;//+

   //Trailing
   _saveParam.trVal_1 = 600;//+
   _saveParam.trTake_1 = 200;

   _saveParam.trVal_2 = 0;
   _saveParam.trTake_2 = 600;

   _saveParam.trVal_3 = 20;
   _saveParam.trTake_3 = 50;

   _saveParam.trVal_4 = 900;
   _saveParam.trTake_4 = 100;

   _saveParam.trVal_5 = 1000;//++
   _saveParam.trTake_5 = 1400;

   _saveParam.trVal_6 = 1.9;//++
   _saveParam.trTake_6 = 25;
   }

// BTC ML + META
   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 40;

   _saveParam.SLBB1 = 180;
   _saveParam.SLBB2 = 0;
   _saveParam.SLTouch_1 = 500;
   _saveParam.SLTouch_2 = 500;
   
   _saveParam.SL_Border = 300;
   _saveParam.SL_filters = 180;
   _saveParam.TP_filters = 250;// 54% 50-50,300 49%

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

   _saveParam.BorderHighFromLevel = 130;
   _saveParam.BorderLowFromLevel = 10;
   }



//// BNB
// LOT 0.1
//// 4
////2019.4+
//   _saveParam.BarSize = 30;//+
//   _saveParam.TakeClose = 35;
//
//   _saveParam.SLBB1 = 200;
//   _saveParam.SLBB2 = 0;
//
//   _saveParam.SL_trade = 180;//+now
//   _saveParam.SL_filters = 180;// 
//   _saveParam.TP_filters = 250;//50% 50-50 
//
//   _saveParam.timeTradeFinish = 23;
//   _saveParam.timeTradeFinishFriday = 16;
//   _saveParam.timeTradeStart = 1;
//
//   _saveParam.bar1_break = 0;//+
//   _saveParam.bar2_break = 80;
//   _saveParam.bar3_break = 700;
//   _saveParam.bar4_break = 850;
//   _saveParam.MA240_break = -100;
//
//   _saveParam.BorderHighFromLevel = 480;
//   _saveParam.BorderLowFromLevel = 10;

   //_saveParam.TP_trade = 1400;
   //_saveParam.SL_trade = 180;//+
   //_saveParam.SL_Border = 250;

//SOLANA
////4 ballov /sharp 6 // lot 0.01
////2021

////+ 51% 50-50 250 Multi

//   if(InpWhichPrintOrModel == _MODEL_FIL)
//   {
//   _saveParam.BarSize = -200;//+
//   _saveParam.TakeClose = 45;
//
//   _saveParam.SLBB1 = 160;
//   _saveParam.SLBB2 = 120;
//   _saveParam.SLTouch_1 = 0;
//   _saveParam.SLTouch_2 = 0;
//   
//   _saveParam.timeTradeFinish = 21;
//   _saveParam.timeTradeFinishFriday = 19;
//   _saveParam.timeTradeStart = 1;
//   _saveParam.ATR_Weekend = 8.5;
//   _saveParam.ATR_Summer = 4;
//
//   _saveParam.bar1_break = 40;//+
//   _saveParam.bar2_break = 160;
//   _saveParam.bar3_break = 350;
//   _saveParam.bar4_break = 300;
//   _saveParam.MA240_break = -50;
//
//   _saveParam.BorderHighFromLevel = 200;
//   _saveParam.BorderLowFromLevel = 0;
//
//   _saveParam.TP_trade = 1800;
//   _saveParam.SL_trade = 180;
//   _saveParam.SL_Border = 300;

//   //Trailing
//   _saveParam.trVal_1 = 1400;//+
//   _saveParam.trTake_1 = 50;
//
//   _saveParam.trVal_2 = 0;
//   _saveParam.trTake_2 = 200;
//
//   _saveParam.trVal_3 = 20;
//   _saveParam.trTake_3 = 100;
//
//   _saveParam.trVal_4 = 1000;
//   _saveParam.trTake_4 = 100;
//
//   _saveParam.trVal_5 = 2000;//++
//   _saveParam.trTake_5 = 1200;
//
//   _saveParam.trVal_6 = 1.4;//++
//   _saveParam.trTake_6 = 0;
//   }
}
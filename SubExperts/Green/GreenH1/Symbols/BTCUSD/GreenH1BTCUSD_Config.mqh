class CGreenH1BTCUSD_Config : public CConfig
{
   public: CGreenH1BTCUSD_Config();
};


CGreenH1BTCUSD_Config::CGreenH1BTCUSD_Config()
{
   if(InpWhichPrintOrModel == _MODEL_FIL)
   {
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 180;//+..

   _saveParam.SLBB1 = 300;
   _saveParam.SLTouch_1 = -400;
   //_saveParam.SLTouch_2 = -1000;

   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 17;
   _saveParam.timeTradeStart = 0;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.MinGreenLength = 70;
   _saveParam.MagentaGreenDays = 2;
   _saveParam.TotalGreenDays = 3;

   _saveParam.greenH1H2_size1 = 1;
   _saveParam.greenH1H2_size2 = 1.2;
   _saveParam.greenH1_size1 = 800;
   _saveParam.greenH1_size2 = 800;

   _saveParam.BorderFromGreen = 600;
   _saveParam.BorderFromBB_Green = 300;
   _saveParam.Fibo = 0.15;

   _saveParam.SL_Border = 800;
   _saveParam.TP_trade = 2200;
   _saveParam.SL_trade = 300;//+

//   //Trailing
//   _saveParam.trVal_1 = 1200;//+
//   _saveParam.trTake_1 = 120;//+
//
//   _saveParam.trVal_2 = 100000;
//   _saveParam.trTake_2 = 100000;
//
//   _saveParam.trVal_3 = 500;//++
//   _saveParam.trTake_3 = 500;
//
//   _saveParam.trVal_4 = 8000;//+
//   _saveParam.trTake_4 = 500;
//
//   _saveParam.trVal_5 = 4000;//+++
//   _saveParam.trTake_5 = 1200;
//
//   _saveParam.trVal_6 = 1.9;//+
//   _saveParam.trTake_6 = 4000;
   }

// BTC ML + META
   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 180;

   //_saveParam.SLBB1 = 180;
   //_saveParam.SLBB2 = 0;
   //_saveParam.SLTouch_1 = 500;
   //_saveParam.SLTouch_2 = 500;

   _saveParam.SL_Border = 900;
   _saveParam.SL_filters = 0;
   _saveParam.TP_filters = 2500;// 54% 

   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;
   _saveParam.Fibo = 0.1;
   
   _saveParam.MinGreenLength = 20;
   _saveParam.MagentaGreenDays = 2;
   _saveParam.TotalGreenDays = 3;

   _saveParam.greenH1H2_size1 = 1.2;
   _saveParam.greenH1H2_size2 = 1.2;
   _saveParam.greenH1_size1 = 1200;
   _saveParam.greenH1_size2 = 1200;

   _saveParam.BorderFromGreen = 400;
   _saveParam.BorderFromBB_Green = 0;
   }
}
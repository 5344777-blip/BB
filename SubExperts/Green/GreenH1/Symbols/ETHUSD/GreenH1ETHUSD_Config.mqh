class CGreenH1ETHUSD_Config : public CConfig
{
   public: CGreenH1ETHUSD_Config();
};


CGreenH1ETHUSD_Config::CGreenH1ETHUSD_Config()
{
   if(InpWhichPrintOrModel == _MODEL_FIL)
   {
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 110;//+..

   _saveParam.SLBB1 = 250;
   //_saveParam.SLTouch_1 = -1000;
   //_saveParam.SLTouch_2 = -1000;

   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 17;
   _saveParam.timeTradeStart = 0;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.MinGreenLength = 8;
   _saveParam.MagentaGreenDays = 4;
   _saveParam.TotalGreenDays = 8;

   _saveParam.greenH1H2_size1 = 1.1;
   _saveParam.greenH1H2_size2 = 1.1;
   _saveParam.greenH1_size1 = 200;
   _saveParam.greenH1_size2 = 200;

   _saveParam.BorderFromGreen = 50;
   _saveParam.BorderFromBB_Green = 0;
   _saveParam.Fibo = 0.05;
   
   _saveParam.SL_Border = 400;
   _saveParam.TP_trade = 1700;
   _saveParam.SL_trade = 0;//+

   //Trailing
   _saveParam.trVal_1 = 1200;//+
   _saveParam.trTake_1 = 120;//+

   _saveParam.trVal_2 = 100000;
   _saveParam.trTake_2 = 100000;

   _saveParam.trVal_3 = 500;//++
   _saveParam.trTake_3 = 500;

   _saveParam.trVal_4 = 8000;//+
   _saveParam.trTake_4 = 500;

   _saveParam.trVal_5 = 4000;//+++
   _saveParam.trTake_5 = 1200;

   _saveParam.trVal_6 = 1.9;//+
   _saveParam.trTake_6 = 4000;
   }

// BTC ML + META
   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
   _saveParam.BarSize = -500;
   _saveParam.TakeClose = 80;

   //_saveParam.SLBB1 = 180;
   //_saveParam.SLBB2 = 0;
   //_saveParam.SLTouch_1 = 500;
   //_saveParam.SLTouch_2 = 500;

   _saveParam.SL_Border = 600;
   _saveParam.SL_filters = 0;
   _saveParam.TP_filters = 2500;// 54% 

   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;
   _saveParam.ATR_Weekend = 0;
   _saveParam.ATR_Summer = 0;

   _saveParam.MinGreenLength = 4;
   _saveParam.MagentaGreenDays = 8;
   _saveParam.TotalGreenDays = 8;

   _saveParam.greenH1H2_size1 = 1;
   _saveParam.greenH1H2_size2 = 1;
   _saveParam.greenH1_size1 = 150;
   _saveParam.greenH1_size2 = 150;

   _saveParam.BorderFromGreen = 0;
   _saveParam.BorderFromBB_Green = 0;
   }
}

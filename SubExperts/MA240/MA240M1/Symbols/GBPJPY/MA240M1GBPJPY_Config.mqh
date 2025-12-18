class CMA240M1GBPJPY_Config : public CConfig
{
   public: CMA240M1GBPJPY_Config();
};


CMA240M1GBPJPY_Config::CMA240M1GBPJPY_Config()
{
//2009+
   //_saveParam.BarSize = -100;
   //_saveParam.barsMA = 55;
   //_saveParam.TPBB = 80;//320
   //_saveParam.SLTouchBB = 160;
   //_saveParam.SLTouch34 = 40;
   //_saveParam.SLGreen = 260;
   //_saveParam.timeTradeFinish = 23;
   //_saveParam.timeTradeFinishFriday = 19;
   //_saveParam.timeTradeStart = 0;
//EURJPY

////2009+
   _saveParam.BarSize = -220;
   _saveParam.barsMA = 80;
   _saveParam.TPBB = 140;//320
   _saveParam.SLTouchBB = 100;
   _saveParam.SLTouch34 = 60;
   _saveParam.SLGreen = 220;
   _saveParam.SL_filters = 180;
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 15;
   _saveParam.timeTradeStart = 0;
//   //+GBPJPY

// if(InpSymbol == EURJPY) {optTP = 1100; optSL = 220; optBorder = 260;//
   _saveParam.SL_Border = 260;
   _saveParam.TP_trade = 1100;
   _saveParam.SL_trade = 220;
}

class CMA240M1USDJPY_Config : public CConfig
{
   public: CMA240M1USDJPY_Config();
};


CMA240M1USDJPY_Config::CMA240M1USDJPY_Config()
{
//2010+ cadjpy
   _saveParam.BarSize = -100;
   _saveParam.barsMA = 80;
   _saveParam.TPBB = 120;//320
   _saveParam.SLTouchBB = 80;
   _saveParam.SLTouch34 = 120;
   _saveParam.SLGreen = 180;
   _saveParam.timeTradeFinish = 22;
   _saveParam.timeTradeFinishFriday = 18;
   _saveParam.timeTradeStart = 1;
   //+

// usdjpy 2400 1600 180 // cadjpy 900 2600 200
   _saveParam.SL_Border = 250;
   _saveParam.TP_trade = 900;
   _saveParam.SL_trade = 200;


//2010+ usdjpy
   //_saveParam.BarSize = -100;
   //_saveParam.barsMA = 95;
   //_saveParam.TPBB = 130;
   //_saveParam.SLTouchBB = 80;
   //_saveParam.SLTouch34 = 0;
   //_saveParam.SLGreen = 180;
   //_saveParam.SL_filters = 180;
   //_saveParam.timeTradeFinish = 22;
   //_saveParam.timeTradeFinishFriday = 18;
   //_saveParam.timeTradeStart = 2;
   //+
}

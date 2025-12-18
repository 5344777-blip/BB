class CMA240M1EURUSD_Config : public CConfig
{
   public: CMA240M1EURUSD_Config();
};


CMA240M1EURUSD_Config::CMA240M1EURUSD_Config()
{
//2009+
   _saveParam.BarSize = -100;
   _saveParam.barsMA = 75;
   _saveParam.TPBB = 140;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = 20;
   _saveParam.SLGreen = 180;
   _saveParam.timeTradeFinish = 21;
   _saveParam.timeTradeFinishFriday = 20;
   _saveParam.timeTradeStart = 1;
   //+

   _saveParam.SL_Border = 240;
   _saveParam.TP_trade = 1500;
   _saveParam.SL_trade = 160;
}

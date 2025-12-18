class CBBM1EURUSD_Config : public CConfig
{
   public: CBBM1EURUSD_Config();
};


CBBM1EURUSD_Config::CBBM1EURUSD_Config()
{
   _saveParam.BarSize = -200;
   _saveParam.barsMA = 50;
   _saveParam.TPBB = 160;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = -20;
   _saveParam.SLGreen = 60;
   _saveParam.timeTradeFinish = 22;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 1;
   _saveParam.SL_filters = 150;
   _saveParam.TP_filters = 0.24;

   _saveParam.SL_Border = 250;
   _saveParam.TP_trade = 1100;
   _saveParam.SL_trade = 60;
}

class CBBM5EURUSD_Config : public CConfig
{
   public: CBBM5EURUSD_Config();
};


CBBM5EURUSD_Config::CBBM5EURUSD_Config()
{
   _saveParam.BarSize = -200;
   _saveParam.barsMA = 50;
   _saveParam.TPBB = 160;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 60;
   _saveParam.timeTradeFinish = 22;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 1;
   _saveParam.SL_filters = 140;
   _saveParam.TP_filters = 0.23;

   _saveParam.SL_Border = 250;
   _saveParam.TP_trade = 1100;
   _saveParam.SL_trade = 140;
}

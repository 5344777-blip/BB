class CMA120H1BTCUSD_Config : public CConfig
{
   public: CMA120H1BTCUSD_Config();
};


CMA120H1BTCUSD_Config::CMA120H1BTCUSD_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 150;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = -200;
   _saveParam.SLGreen = 120;
   _saveParam.SL_filters = 450;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 450;
   _saveParam.TP_trade = 1500;
   _saveParam.SL_trade = 280;
   
}

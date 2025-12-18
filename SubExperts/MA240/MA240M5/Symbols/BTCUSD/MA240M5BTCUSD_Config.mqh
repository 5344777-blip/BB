class CMA240M5BTCUSD_Config : public CConfig
{
   public: CMA240M5BTCUSD_Config();
};


CMA240M5BTCUSD_Config::CMA240M5BTCUSD_Config()
{
   _saveParam.BarSize = -70;
   _saveParam.barsMA = 85;
   _saveParam.TPBB = 130;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = -20;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 1;

   _saveParam.SL_Border = 300;
   _saveParam.TP_trade = 3500;
   _saveParam.SL_trade = 240;
}

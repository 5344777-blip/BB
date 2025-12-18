class CMA240M1GBPUSD_Config : public CConfig
{
   public: CMA240M1GBPUSD_Config();
};


CMA240M1GBPUSD_Config::CMA240M1GBPUSD_Config()
{
//2009+
   _saveParam.BarSize = -150;
   _saveParam.barsMA = 50;
   _saveParam.TPBB = 150;
   _saveParam.SLTouchBB = 150;
   _saveParam.SLTouch34 = 100;
   _saveParam.SLGreen = 120;
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 18;
   _saveParam.timeTradeStart = 1;
   _saveParam.SL_filters = 180;
   _saveParam.TP_filters = 0.48;

   _saveParam.SL_Border = 240;
   _saveParam.TP_trade = 1400;
   _saveParam.SL_trade = 180;
}

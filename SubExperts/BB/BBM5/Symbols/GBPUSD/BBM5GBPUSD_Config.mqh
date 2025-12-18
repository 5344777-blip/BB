class CBBM5GBPUSD_Config : public CConfig
{
   public: CBBM5GBPUSD_Config();
};


CBBM5GBPUSD_Config::CBBM5GBPUSD_Config()
{
   _saveParam.BarSize = -150;
   _saveParam.barsMA = 50;//90 trade
   _saveParam.TPBB = 140;
   _saveParam.SLTouchBB = 160;
   _saveParam.SLTouch34 = 40;
   _saveParam.SLGreen = 180;
   _saveParam.TP_filters = 0.23;
   _saveParam.SL_filters = 120;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 19;
   _saveParam.timeTradeStart = 1;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 200;
   _saveParam.TP_trade = 1500;
   _saveParam.SL_trade = 120;
}

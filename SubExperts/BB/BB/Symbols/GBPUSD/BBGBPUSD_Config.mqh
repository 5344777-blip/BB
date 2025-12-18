class CBBGBPUSD_Config : public CConfig
{
   public: CBBGBPUSD_Config();
};

CBBGBPUSD_Config::CBBGBPUSD_Config()
{
   //2010+
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 50;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 200;
   _saveParam.SL_filters = 250;
   _saveParam.TP_filters = 0.23;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 16;
   _saveParam.timeTradeStart = 4;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 2000;
   _saveParam.SL_trade = 220;
}

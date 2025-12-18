class CBBM5ETHUSD_Config : public CConfig
{
   public: CBBM5ETHUSD_Config();
};


CBBM5ETHUSD_Config::CBBM5ETHUSD_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = -200;
   _saveParam.SLGreen = 120;
   _saveParam.TP_filters = 0.25;
   _saveParam.SL_filters = 140;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 0;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 250;
   _saveParam.TP_trade = 700;
   _saveParam.SL_trade = 140;
}

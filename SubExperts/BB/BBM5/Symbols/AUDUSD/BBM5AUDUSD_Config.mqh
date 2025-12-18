class CBBM5AUDUSD_Config : public CConfig
{
   public: CBBM5AUDUSD_Config();
};


CBBM5AUDUSD_Config::CBBM5AUDUSD_Config()
{
   _saveParam.BarSize = -150;
   _saveParam.barsMA = 100;//50 train // 100 trade
   _saveParam.TPBB = 170;
   _saveParam.SLTouchBB = 60;
   _saveParam.SLTouch34 = 0;
   _saveParam.SLGreen = 100;
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 18;
   _saveParam.timeTradeStart = 0;
   _saveParam.SL_filters = 150;
   _saveParam.TP_filters = 0.23;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 200;
   _saveParam.TP_trade = 1000;
   _saveParam.SL_trade = 140;
}

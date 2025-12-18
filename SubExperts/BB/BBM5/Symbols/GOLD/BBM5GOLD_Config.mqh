class CBBM5GOLD_Config : public CConfig
{
   public: CBBM5GOLD_Config();
};


CBBM5GOLD_Config::CBBM5GOLD_Config()
{
   _saveParam.BarSize = -200;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 240;
   _saveParam.SLTouchBB = 40;
   _saveParam.SLTouch34 = 40;
   _saveParam.SLGreen = 120;
   _saveParam.SL_filters = 150;
   _saveParam.TP_filters = 0.24;
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 20;
   _saveParam.timeTradeStart = 1;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 200;
   _saveParam.TP_trade = 1000;
   _saveParam.SL_trade = 150;
}

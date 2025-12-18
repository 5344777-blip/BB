class CBBM5GBPJPY_Config : public CConfig
{
   public: CBBM5GBPJPY_Config();
};


CBBM5GBPJPY_Config::CBBM5GBPJPY_Config()
{
   _saveParam.BarSize = -150;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 180;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 40;
   _saveParam.SLGreen = 120;
   _saveParam.timeTradeFinish = 22;
   _saveParam.timeTradeFinishFriday = 15;
   _saveParam.timeTradeStart = 3;
   _saveParam.SL_filters = 140;
   _saveParam.TP_filters = 0.47;

//120 sl trade
   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 180;
   _saveParam.TP_trade = 700;
   _saveParam.SL_trade = 120;
}

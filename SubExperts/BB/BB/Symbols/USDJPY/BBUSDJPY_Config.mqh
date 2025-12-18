class CBBUSDJPY_Config : public CConfig
{
   public: CBBUSDJPY_Config();
};


CBBUSDJPY_Config::CBBUSDJPY_Config()
{
   //Train 2010+
   _saveParam.BarSize = -60;
   _saveParam.barsMA = 70;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 40;
   _saveParam.SLTouch34 = 40;
   _saveParam.SLGreen = 0;
   _saveParam.SL_filters = 200;
   _saveParam.TP_filters = 0.23;
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 19;
   _saveParam.timeTradeStart = 0;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 340;
   _saveParam.TP_trade = 1600;
   _saveParam.SL_trade = 200;
}

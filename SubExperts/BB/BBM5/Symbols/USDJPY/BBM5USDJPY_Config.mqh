class CBBM5USDJPY_Config : public CConfig
{
   public: CBBM5USDJPY_Config();
};


CBBM5USDJPY_Config::CBBM5USDJPY_Config()
{
//2008
   _saveParam.BarSize = -100;
   _saveParam.barsMA = 100;//40
   _saveParam.TPBB = 240;
   _saveParam.SLTouchBB = 80;
   _saveParam.SLTouch34 = 150;
   _saveParam.SLGreen = 150;
   _saveParam.SL_filters = 120;
   _saveParam.TP_filters = 0.24;
   _saveParam.timeTradeFinish = 19;
   _saveParam.timeTradeFinishFriday = 16;
   _saveParam.timeTradeStart = 0;

//2700
   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 200;
   _saveParam.TP_trade = 1000;
   _saveParam.SL_trade = 120;
}

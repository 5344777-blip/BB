class CBBM5EURCHF_Config : public CConfig
{
   public: CBBM5EURCHF_Config();
};


CBBM5EURCHF_Config::CBBM5EURCHF_Config()
{
//2010
   _saveParam.BarSize = -150;
   _saveParam.barsMA = 75;
   _saveParam.TPBB = 160;
   _saveParam.SLTouchBB = 160;
   _saveParam.SLTouch34 = 120;
   _saveParam.SLGreen = 200;
   _saveParam.TP_filters = 0.24;
   _saveParam.timeTradeFinish = 21;
   _saveParam.timeTradeFinishFriday = 21;
   _saveParam.SL_filters = 120;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 200;
   _saveParam.TP_trade = 1500;
   _saveParam.SL_trade = 120;
}

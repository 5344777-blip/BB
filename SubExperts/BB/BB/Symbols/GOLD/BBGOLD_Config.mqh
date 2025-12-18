class CBBGOLD_Config : public CConfig
{
   public: CBBGOLD_Config();
};


CBBGOLD_Config::CBBGOLD_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 200;
   
   _saveParam.SL_filters = 200;
   _saveParam.TP_filters = 0.23;

   _saveParam.SL_trade = 200;
   _saveParam.TP_trade = 1000;
   
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 17;
   _saveParam.timeTradeStart = 1;

   _saveParam.BorderHighFromLevel_BB = 0.3;
   _saveParam.BorderLowFromLevel_BB = 0;
   _saveParam.SL_Border = 320;
   _saveParam.TP_trade = 4000;
   _saveParam.SL_trade = 200;
}

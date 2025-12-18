class CBBM1GOLD_Config : public CConfig
{
   public: CBBM1GOLD_Config();
};


CBBM1GOLD_Config::CBBM1GOLD_Config()
{
   _saveParam.BarSize = -100;
   _saveParam.barsMA = 50;//90 trade
   _saveParam.TPBB = 200;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = 40;
   _saveParam.SLGreen = 60;
   _saveParam.TP_filters = 0.47;
   _saveParam.SL_filters = 50;
   _saveParam.timeTradeFinish = 21;
   _saveParam.timeTradeFinishFriday = 18;
   _saveParam.timeTradeStart = 1;

   _saveParam.SL_Border = 100;
   _saveParam.TP_trade = 1000;
   _saveParam.SL_trade = 70;
}

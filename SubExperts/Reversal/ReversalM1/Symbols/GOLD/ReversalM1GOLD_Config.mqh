class CReversalM1GOLD_Config : public CConfig
{
   public: CReversalM1GOLD_Config();
};


CReversalM1GOLD_Config::CReversalM1GOLD_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = -200;
   _saveParam.SLGreen = 120;
   _saveParam.SL_filters = 80;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 320;
   _saveParam.TP_trade = 4000;
   _saveParam.SL_trade = 200;
}

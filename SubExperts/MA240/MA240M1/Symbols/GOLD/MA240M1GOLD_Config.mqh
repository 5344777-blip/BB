class CMA240M1GOLD_Config : public CConfig
{
   public: CMA240M1GOLD_Config();
};


CMA240M1GOLD_Config::CMA240M1GOLD_Config()
{
   _saveParam.BarSize = -100;
   _saveParam.barsMA = 90;
   _saveParam.TPBB = 140;
   _saveParam.SLTouchBB = 40;
   _saveParam.SLTouch34 = 120;
   _saveParam.SLGreen = 220;
   _saveParam.SL_filters = 160;
   _saveParam.TP_filters = 0.25;
   _saveParam.timeTradeFinish = 18;
   _saveParam.timeTradeFinishFriday = 18;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 240;
   _saveParam.TP_trade = 1500;
   _saveParam.SL_trade = 180;
}

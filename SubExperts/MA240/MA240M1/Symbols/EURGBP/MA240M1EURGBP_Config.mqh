class CMA240M1EURGBP_Config : public CConfig
{
   public: CMA240M1EURGBP_Config();
};


CMA240M1EURGBP_Config::CMA240M1EURGBP_Config()
{
   _saveParam.BarSize = -150;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 140;
   _saveParam.SLTouchBB = 80;
   _saveParam.SLTouch34 = 40;
   _saveParam.SLGreen = 180;
   _saveParam.SL_filters = 180;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 19;
   _saveParam.timeTradeStart = 1;

   _saveParam.SL_Border = 250;
   _saveParam.TP_trade = 1300;
   _saveParam.SL_trade = 180;
}

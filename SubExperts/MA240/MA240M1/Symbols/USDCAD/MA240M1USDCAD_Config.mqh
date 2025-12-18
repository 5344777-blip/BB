class CMA240M1USDCAD_Config : public CConfig
{
   public: CMA240M1USDCAD_Config();
};


CMA240M1USDCAD_Config::CMA240M1USDCAD_Config()
{
//2010+
   _saveParam.BarSize = -150;
   _saveParam.barsMA = 65;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 120;
   _saveParam.SLTouch34 = 40;
   _saveParam.SLGreen = 240;
   _saveParam.SL_filters = 200;//
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;
   //+

   _saveParam.SL_Border = 250;
   _saveParam.TP_trade = 1300;
   _saveParam.SL_trade = 200;
}

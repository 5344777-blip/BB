class CMA240M5NZDUSD_Config : public CConfig
{
   public: CMA240M5NZDUSD_Config();
};


CMA240M5NZDUSD_Config::CMA240M5NZDUSD_Config()
{
   _saveParam.BarSize = -150;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 140;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 20;
   _saveParam.timeTradeStart = 1;

   _saveParam.SL_Border = 230;
   _saveParam.TP_trade = 1300;
   _saveParam.SL_trade = 180;
}

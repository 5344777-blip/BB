class CMA240M1AUDUSD_Config : public CConfig
{
   public: CMA240M1AUDUSD_Config();
};


CMA240M1AUDUSD_Config::CMA240M1AUDUSD_Config()
{
//2009+
   _saveParam.BarSize = -140;
   _saveParam.barsMA = 75;
   _saveParam.TPBB = 160;//240//2400 Take
   _saveParam.SLTouchBB = 120;
   _saveParam.SLTouch34 = 80;
   _saveParam.SLGreen = 200;
   _saveParam.timeTradeFinish = 22;
   _saveParam.timeTradeFinishFriday = 16;
   _saveParam.timeTradeStart = 1;
   //+++

   ////1200
   _saveParam.SL_Border = 220;
   _saveParam.TP_trade = 1200;
   _saveParam.SL_trade = 180;
}

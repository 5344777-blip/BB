class CMA240M1EURCHF_Config : public CConfig
{
   public: CMA240M1EURCHF_Config();
};


CMA240M1EURCHF_Config::CMA240M1EURCHF_Config()
{
   _saveParam.BarSize = -100;
   _saveParam.barsMA = 85;
   _saveParam.TPBB = 180;
   _saveParam.SLTouchBB = 40;
   _saveParam.SLTouch34 = 40;
   _saveParam.SLGreen = 220;
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 16;
   _saveParam.timeTradeStart = 1;

   //usdchf 2100 1600
   _saveParam.SL_Border = 204;
   _saveParam.TP_trade = 1600;
   _saveParam.SL_trade = 160;
}

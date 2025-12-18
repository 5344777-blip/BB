class CBBM5USDCAD_Config : public CConfig
{
   public: CBBM5USDCAD_Config();
};


CBBM5USDCAD_Config::CBBM5USDCAD_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 120;
   _saveParam.SL_filters = 120;
   _saveParam.TP_filters = 0.48;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 2000;
   _saveParam.SL_trade = 240;
}

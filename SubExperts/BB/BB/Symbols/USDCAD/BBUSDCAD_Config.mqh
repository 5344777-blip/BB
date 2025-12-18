class CBBUSDCAD_Config : public CConfig
{
   public: CBBUSDCAD_Config();
};


CBBUSDCAD_Config::CBBUSDCAD_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 200;
   _saveParam.SL_filters = 250;
   _saveParam.TP_filters = 0.47;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 400;
   _saveParam.TP_trade = 2200;
   _saveParam.SL_trade = 260;
}

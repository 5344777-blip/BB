class CGreenM30USDJPY_Config : public CConfig
{
   public: CGreenM30USDJPY_Config();
};


CGreenM30USDJPY_Config::CGreenM30USDJPY_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 100;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 200;
   _saveParam.SL_filters = 250;
   _saveParam.TP_filters = 0.24;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 500;
   _saveParam.TP_trade = 1900;
   _saveParam.SL_trade = 500;
}

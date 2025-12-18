class CGreenM30SILVER_Config : public CConfig
{
   public: CGreenM30SILVER_Config();
};


CGreenM30SILVER_Config::CGreenM30SILVER_Config()
{
   //_saveParam.BarSize = ;
   //_saveParam.barsMA = ;
   //_saveParam.TPBB = ;
   //_saveParam.SLTouchBB = ;
   //_saveParam.SLTouch34 = ;
   //_saveParam.SLGreen = ;
   //_saveParam.SL_filters = ;
   //_saveParam.timeTradeFinish = ;
   //_saveParam.timeTradeFinishFriday = ;
   //_saveParam.timeTradeStart = ;

   _saveParam.SL_Border = 300;
   _saveParam.TP_trade = 1900;
   _saveParam.SL_trade = 240;
}

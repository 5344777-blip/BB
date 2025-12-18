class CGreenM30EURGBP_Config : public CConfig
{
   public: CGreenM30EURGBP_Config();
};


CGreenM30EURGBP_Config::CGreenM30EURGBP_Config()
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

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 2000;
   _saveParam.SL_trade = 240;
}

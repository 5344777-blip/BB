class CGreenM30NQ100_Config : public CConfig
{
   public: CGreenM30NQ100_Config();
};


CGreenM30NQ100_Config::CGreenM30NQ100_Config()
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
   _saveParam.TP_trade = 1850;
   _saveParam.SL_trade = 160;
}

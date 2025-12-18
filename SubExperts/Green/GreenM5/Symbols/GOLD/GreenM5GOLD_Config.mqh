class CGreenM5GOLD_Config : public CConfig
{
   public: CGreenM5GOLD_Config();
};


CGreenM5GOLD_Config::CGreenM5GOLD_Config()
{
   //_saveParam.BarSize = ;
   //_saveParam.barsMA = ;
   //_saveParam.TPBB = ;
   //_saveParam.SLTouchBB = ;
   //_saveParam.SLTouch34 = ;
   //_saveParam.SLGreenM5 = ;
   //_saveParam.SL_filters = ;
   //_saveParam.timeTradeFinish = ;
   //_saveParam.timeTradeFinishFriday = ;
   //_saveParam.timeTradeStart = ;

   _saveParam.SL_Border = 320;
   _saveParam.TP_trade = 4000;
   _saveParam.SL_trade = 200;
}

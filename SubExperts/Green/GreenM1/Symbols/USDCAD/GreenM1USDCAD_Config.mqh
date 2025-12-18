class CGreenM1USDCAD_Config : public CConfig
{
   public: CGreenM1USDCAD_Config();
};


CGreenM1USDCAD_Config::CGreenM1USDCAD_Config()
{
   //_saveParam.BarSize = ;
   //_saveParam.barsMA = ;
   //_saveParam.TPBB = ;
   //_saveParam.SLTouchBB = ;
   //_saveParam.SLTouch34 = ;
   //_saveParam.SLGreenM1 = ;
   //_saveParam.SL_filters = ;
   //_saveParam.timeTradeFinish = ;
   //_saveParam.timeTradeFinishFriday = ;
   //_saveParam.timeTradeStart = ;

   _saveParam.SL_Border = 400;
   _saveParam.TP_trade = 2200;
   _saveParam.SL_trade = 260;
}

class CGreenM5USDCAD_Config : public CConfig
{
   public: CGreenM5USDCAD_Config();
};


CGreenM5USDCAD_Config::CGreenM5USDCAD_Config()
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

   _saveParam.SL_Border = 400;
   _saveParam.TP_trade = 2200;
   _saveParam.SL_trade = 260;
}

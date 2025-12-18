class CGreenM5AUDUSD_Config : public CConfig
{
   public: CGreenM5AUDUSD_Config();
};


CGreenM5AUDUSD_Config::CGreenM5AUDUSD_Config()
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

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 2400;
   _saveParam.SL_trade = 180;
}

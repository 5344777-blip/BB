class CGreenM1BTCUSD_Config : public CConfig
{
   public: CGreenM1BTCUSD_Config();
};


CGreenM1BTCUSD_Config::CGreenM1BTCUSD_Config()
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
   _saveParam.TP_trade = 4200;
   _saveParam.SL_trade = 180;
}

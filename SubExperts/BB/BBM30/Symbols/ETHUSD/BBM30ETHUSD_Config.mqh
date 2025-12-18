class CBBM30ETHUSD_Config : public CConfig
{
   public: CBBM30ETHUSD_Config();
};


CBBM30ETHUSD_Config::CBBM30ETHUSD_Config()
{
   //_saveParam.BarSize = ;
   //_saveParam.barsMA = ;
   //_saveParam.TPBBM30 = ;
   //_saveParam.SLTouchBBM30 = ;
   //_saveParam.SLTouch34 = ;
   //_saveParam.SLGreen = ;
   //_saveParam.SL_filters = ;
   //_saveParam.timeTradeFinish = ;
   //_saveParam.timeTradeFinishFriday = ;
   //_saveParam.timeTradeStart = ;

   _saveParam.SL_Border = 400;
   _saveParam.TP_trade = 4200;
   _saveParam.SL_trade = 200;
}

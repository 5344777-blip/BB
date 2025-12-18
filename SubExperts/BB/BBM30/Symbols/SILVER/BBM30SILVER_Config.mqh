class CBBM30SILVER_Config : public CConfig
{
   public: CBBM30SILVER_Config();
};


CBBM30SILVER_Config::CBBM30SILVER_Config()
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

   _saveParam.SL_Border = 300;
   _saveParam.TP_trade = 1900;
   _saveParam.SL_trade = 240;
}

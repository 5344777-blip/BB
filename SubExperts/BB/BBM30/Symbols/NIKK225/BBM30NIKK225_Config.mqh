class CBBM30NIKK225_Config : public CConfig
{
   public: CBBM30NIKK225_Config();
};


CBBM30NIKK225_Config::CBBM30NIKK225_Config()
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

   _saveParam.SL_Border = 340;
   _saveParam.TP_trade = 2400;
   _saveParam.SL_trade = 180;
}

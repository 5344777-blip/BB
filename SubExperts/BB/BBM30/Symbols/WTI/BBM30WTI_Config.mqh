class CBBM30WTI_Config : public CConfig
{
   public: CBBM30WTI_Config();
};


CBBM30WTI_Config::CBBM30WTI_Config()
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
   _saveParam.TP_trade = 2100;
   _saveParam.SL_trade = 200;
}

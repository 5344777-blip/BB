class CBBNIKK225_Config : public CConfig
{
   public: CBBNIKK225_Config();
};


CBBNIKK225_Config::CBBNIKK225_Config()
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

   _saveParam.SL_Border = 2400;
   _saveParam.TP_trade = 180;
   _saveParam.SL_trade = 340;
}

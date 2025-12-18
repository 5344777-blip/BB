class CBBNQ100_Config : public CConfig
{
   public: CBBNQ100_Config();
};


CBBNQ100_Config::CBBNQ100_Config()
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

   _saveParam.SL_Border = 300;
   _saveParam.TP_trade = 16018500;
   _saveParam.SL_trade = 160;
}

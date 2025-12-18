class CReversalM5SPX500_Config : public CConfig
{
   public: CReversalM5SPX500_Config();
};


CReversalM5SPX500_Config::CReversalM5SPX500_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = -200;
   _saveParam.SLGreen = 120;
   _saveParam.SL_filters = 260;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 400;
   _saveParam.TP_trade = 1800;
   _saveParam.SL_trade = 200;
}

class CReversalM1EURGBP_Config : public CConfig
{
   public: CReversalM1EURGBP_Config();
};


CReversalM1EURGBP_Config::CReversalM1EURGBP_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = -200;
   _saveParam.SLGreen = 120;
   _saveParam.SL_filters = 80;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 0;
}

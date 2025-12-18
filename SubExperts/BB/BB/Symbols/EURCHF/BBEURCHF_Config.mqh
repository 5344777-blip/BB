class CBBEURCHF_Config : public CConfig
{
   public: CBBEURCHF_Config();
};


CBBEURCHF_Config::CBBEURCHF_Config()
{
   _saveParam.BarSize = 20;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 140;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = 0;
   _saveParam.SLGreen = 0;
   
   _saveParam.SL_filters = 250;
   _saveParam.TP_filters = 0.23;
   
   _saveParam.SL_trade = 200;
   _saveParam.TP_trade = 1000;
   
   _saveParam.timeTradeFinish = 18;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 3;

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 2000;
   _saveParam.SL_trade = 240;
}

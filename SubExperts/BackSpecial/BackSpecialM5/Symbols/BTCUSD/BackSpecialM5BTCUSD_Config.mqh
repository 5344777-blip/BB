class CBackSpecialM5BTCUSD_Config : public CConfig
{
   public: CBackSpecialM5BTCUSD_Config();
};


CBackSpecialM5BTCUSD_Config::CBackSpecialM5BTCUSD_Config()
{
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 240;
   _saveParam.SLTouchBB = 0;
   _saveParam.SLTouch34 = -200;
   _saveParam.SL_filters = 260;
   _saveParam.TP_filters = 400;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 400;
   _saveParam.TP_trade = 3000;
   _saveParam.SL_trade = 300;
}

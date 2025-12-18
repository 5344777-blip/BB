class CBBGBPJPY_Config : public CConfig
{
   public: CBBGBPJPY_Config();
};


CBBGBPJPY_Config::CBBGBPJPY_Config()
{
//GJ 2015 20 16 2
// EJ 2015 20 16 0
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 200;
   _saveParam.SL_filters = 220;
   _saveParam.TP_filters = 0.23;
   _saveParam.timeTradeFinish = 20;
   _saveParam.timeTradeFinishFriday = 16;
   _saveParam.timeTradeStart = 2;

   _saveParam.SL_Border = 340;
   _saveParam.TP_trade = 2100;
   _saveParam.SL_trade = 220;
}

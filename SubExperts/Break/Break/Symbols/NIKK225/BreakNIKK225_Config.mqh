class CBreakNIKK225_Config : public CConfig
{
   public: CBreakNIKK225_Config();
};


CBreakNIKK225_Config::CBreakNIKK225_Config()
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

   _saveParam.bar1_break = 20;
   _saveParam.bar2_break = 200;
   _saveParam.bar3_break = 220;
   _saveParam.bar4_break = 250;
   _saveParam.MA240_break = -150;

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 2000;
   _saveParam.SL_trade = 240;
}

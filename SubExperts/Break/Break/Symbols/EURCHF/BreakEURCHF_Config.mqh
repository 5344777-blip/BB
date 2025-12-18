class CBreakEURCHF_Config : public CConfig
{
   public: CBreakEURCHF_Config();
};


CBreakEURCHF_Config::CBreakEURCHF_Config()
{
   _saveParam.BarSize = 100;
   _saveParam.TakeClose = 35;

   _saveParam.SLBB1 = 120;
   _saveParam.SLBB2 = 20;

   _saveParam.TP_filters = 400;
   _saveParam.SL_filters = 200;
   
   _saveParam.timeTradeFinish = 17;
   _saveParam.timeTradeFinishFriday = 22;
   _saveParam.timeTradeStart = 3;

   _saveParam.bar1_break = 20;
   _saveParam.bar2_break = 200;
   _saveParam.bar3_break = 220;
   _saveParam.bar4_break = 250;
   _saveParam.MA240_break = 300;

   _saveParam.BorderHighFromLevel = 500;
   _saveParam.BorderLowFromLevel = 10;

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 1500;
   _saveParam.SL_trade = 200;
}
class CBBM30GBPUSD_Config : public CConfig
{
   public: CBBM30GBPUSD_Config();
};


CBBM30GBPUSD_Config::CBBM30GBPUSD_Config()
{
   //Это НЕ наоптимизированные параметры, а значения по умолчанию
   //поставить нужные после ворого шага(InpWhichPrintOrModel == _SETTING)
   _saveParam.BarSize = -500;
   _saveParam.barsMA = 60;
   _saveParam.TPBB = 300;
   _saveParam.SLTouchBB = 200;
   _saveParam.SLTouch34 = 200;
   _saveParam.SLGreen = 200;
   _saveParam.SL_filters = 250;
   _saveParam.TP_filters = 0.25;
   _saveParam.timeTradeFinish = 23;
   _saveParam.timeTradeFinishFriday = 23;
   _saveParam.timeTradeStart = 0;

   _saveParam.SL_Border = 350;
   _saveParam.TP_trade = 2000;
   _saveParam.SL_trade = 300;
}

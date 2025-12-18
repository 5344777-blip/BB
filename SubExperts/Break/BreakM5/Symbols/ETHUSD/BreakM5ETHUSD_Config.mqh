class CBreakM5ETHUSD_Config : public CConfig
{
   public: CBreakM5ETHUSD_Config();
};


CBreakM5ETHUSD_Config::CBreakM5ETHUSD_Config()
{
// WORK ! 2019+
// bez com o4en horosho trade i test

//   _saveParam.BarSize = -300;//100 Hard sharp 10
//   _saveParam.TakeClose = 30;
//
//   _saveParam.SLBB1 = 160;
//   _saveParam.SLBB2 = 40;
//
//   _saveParam.SL_filters = 120;
//   _saveParam.TP_filters = 300;
//
//   _saveParam.timeTradeFinish = 23;
//   _saveParam.timeTradeFinishFriday = 23;
//   _saveParam.timeTradeStart = 0;
//
//   _saveParam.bar1_break = 10;//
//   _saveParam.bar2_break = 20;//40
//   _saveParam.bar3_break = 10;//60
//   _saveParam.bar4_break = 10;//80
//   _saveParam.MA240_break = 300;//++
//
//   _saveParam.BorderHighFromLevel = 100;
//   _saveParam.BorderLowFromLevel = 10;
//
//   _saveParam.SL_Border = 300;//+
//   _saveParam.TP_trade = 1500;
//   _saveParam.SL_trade = 180;//+
   
   
   // trade
   _saveParam.BarSize = 0;//100 Hard sharp 10
   _saveParam.TakeClose = 30;

   _saveParam.SLBB1 = 160;
   _saveParam.SLBB2 = 40;

   _saveParam.SL_filters = 140;
   _saveParam.TP_filters = 220;

   _saveParam.timeTradeFinish = 20;//!
   _saveParam.timeTradeFinishFriday = 17;
   _saveParam.timeTradeStart = 2;

   _saveParam.bar1_break = 10;//
   _saveParam.bar2_break = 240;//40
   _saveParam.bar3_break = 20000;//60
   _saveParam.bar4_break = 20000;//80
   _saveParam.MA240_break = -50;//++

   _saveParam.BorderHighFromLevel = 260;
   _saveParam.BorderLowFromLevel = 10;//60 sharp 9

   _saveParam.SL_Border = 300;//+
   _saveParam.TP_trade = 1500;
   _saveParam.SL_trade = 180;//+



   //Trailing
   _saveParam.trVal_1 = 1000;
   _saveParam.trTake_1 = 80;
   
   _saveParam.trVal_2 = 10;
   _saveParam.trTake_2 = 550;

   _saveParam.trVal_3 = 30;
   _saveParam.trTake_3 = 0;
   
   _saveParam.trVal_4 = 1000;
   _saveParam.trTake_4 = 50;
   
   _saveParam.trVal_5 = 800;
   _saveParam.trTake_5 = 800;
}

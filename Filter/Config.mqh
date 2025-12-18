//все нужные для оптимизации инпуты записываем только сюда
input group ""
input ENUM_MODE_PRINT_OR_MODEL InpWhichPrintOrModel;

input group ""
input int InpNumberBarPrint;
input double InpTarget;

input group ""
input double InpTreshold0 = 2;
input double InpTreshold1 = 2;
input double InpTreshold2 = 2;
input double InpTreshold3 = 2;
input double InpTreshold4 = 2;
input double InpTreshold5 = 2;
input int InpFiltersTreshold = -100;
input group ""

input bool InpIsDrawWaveM15 = true;
input bool InpIsDrawWaveM5 = false;
input bool InpIsDrawWaveH1 = false;
input bool InpIsDrawWaveM30 = false;
input bool InpIsDrawWaveM1 = false;
input group ""


class CConfig
{
   public: CConfig(){};
   public: CConfig(const CConfig &set);

   struct SetParam
   {
      int BarSize;
      int barsMA;
      int TPBB;
      int SLTouchBB;
      int SLTouch34;
      int SLGreen;
      int SL_filters;
      double TP_filters;
      int timeTradeFinish;
      int timeTradeFinishFriday;
      int timeTradeStart;
      int SL_trade;
      int TP_trade;

      int SLBB1;
      int SLBB2;
      int SLTouch_1;
      int SLTouch_2;
      int TakeClose;

      int bar1_break;
      int bar2_break;
      int bar3_break;
      int bar4_break;
      int MA240_break;
      int BorderHighFromLevel;
      int BorderLowFromLevel;

      int greenH1_size1;
      int greenH1_size2;
      double greenH1H2_size1;
      double greenH1H2_size2;
      int MagentaGreenDays;
      int TotalGreenDays;
      int MinGreenLength;
      int BorderFromGreen;
      int BorderFromBB_Green;
      
      double BorderHighFromLevel_BB;
      double BorderLowFromLevel_BB;
      double ATR_Weekend;
      double ATR_Summer;
      double Fibo;
      
      int SL_Border;

      double trVal_1;
      double trVal_2;
      double trVal_3;
      double trVal_4;
      double trVal_5;
      double trVal_6;
      int trTake_1;
      int trTake_2;
      int trTake_3;
      int trTake_4;
      int trTake_5;
      int trTake_6;


      double BorderBB;
      double curr_TP;
      int curr_SL;
   };
   protected: SetParam _param;
   public: SetParam GetSetParam(){return _param;};

   protected: SetParam _saveParam;
};


CConfig::CConfig(const CConfig &set)
{
   _param = set._saveParam;


   if(InpWhichPrintOrModel == _PRICE)
   {
      _param.BarSize = -500;
      _param.barsMA = 60;
      _param.TPBB = 300;
      _param.SLTouchBB = 200;
      _param.SLTouch34 = 200;
      _param.SLGreen = 200;
      _param.SL_filters = 260;
      _param.timeTradeFinish = 23;
      _param.timeTradeFinishFriday = 23;
      _param.timeTradeStart = 0;

      _param.SL_trade = 260;
      _param.TP_trade = 2000;
      _param.BorderHighFromLevel = 500;
      _param.BorderLowFromLevel = 0;

      _param.BorderHighFromLevel_BB = 0.5;
      _param.BorderLowFromLevel_BB = 0;

      _param.TP_filters = 200;

      _param.SLBB1 = 150;
      _param.SLBB2 = 0;
      _param.TakeClose = 50;

      _param.bar1_break = 40;
      _param.bar1_break = 40;
      _param.bar1_break = 40;
      _param.bar1_break = 40;
      _param.MA240_break = 200;

      _param.curr_TP = _param.TP_trade;
      _param.curr_SL = _param.SL_trade;
      return;
   }

   if(InpWhichPrintOrModel == _FILTERS_ML || InpWhichPrintOrModel == _FILTERS_ALL)
   {
      _param.curr_TP = InpTarget;
      _param.curr_SL = _param.SL_filters;
   } else {
      _param.curr_TP = _param.TP_trade;
      _param.curr_SL = _param.SL_trade;
   }
}
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBreak.mqh"
#include "Filters\BreakBaseFiltersAll.mqh"
#include "Filters\BreakBaseFiltersML.mqh"
//#include "Filters\BreakBaseS0.mqh"
//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"
#include "Models\BTCUSD\InitModelsBTCUSD.mqh"


class CSignalBreak : public CSignal
{
   public:CSignalBreak(CConfig* paramExpert);
   public:~CSignalBreak(void){};

   private: bool MainEntryConditionsLong();
   private: bool MainEntryConditionsShort();
   private: virtual void CreatNewFields();
   private: virtual void CreatModel();
   public: virtual bool CheckModels(string direct);
   public: virtual bool Check(string direct);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);

   protected: virtual CArea* GetAreaOpenDealLong();
   protected: virtual CArea* GetAreaOpenDealShort();
};


void CSignalBreak::CreatNewFields()
{
   _F_All = new CBreakBaseFiltersAll();
   _F_ML = new CBreakBaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CBreakGBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CBreakUSDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CBreakEURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CBreakEURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CBreakBTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CBreakAUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CBreakETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CBreakEURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CBreakDAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CBreakGOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CBreakNIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CBreakNQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CBreakNZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CBreakSILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CBreakSPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CBreakTESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CBreakUSDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CBreakWTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CBreakGBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

}


void CSignalBreak::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBreak_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBreak_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   if(InpSymbol == BTCUSD) {CreatModelBreak_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBreak_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBreak_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBreak_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelBreak_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBreak_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBreak_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBreak_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBreak_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBreak_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalBreak::CSignalBreak(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalBreak:: MainEntryConditionsLong()
{
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120_H1 = ExtExpert.GetBB_1440_M5();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120_H4 = ExtExpert.GetBB_120_H4();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   else
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   if(purple.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   _levelLong = bb_120.Upper(1);

   double min_Upper_Purple = INT_MAX;
   for(int i = 1; i <= purple.Length() + 1; i++)
   {
      min_Upper_Purple = MathMin(bb_120.Upper(i),min_Upper_Purple);
   }

   int close_Bar_over = 0;
   double sum_Bar_over = 0;

   for(int i = 1; i <= purple.Length();i++)
   {
      if(iClose(_Symbol,PERIOD_M15,i) > min_Upper_Purple)
      {
         close_Bar_over += 1;
         sum_Bar_over = sum_Bar_over + iClose(_Symbol,PERIOD_M15,i) - min_Upper_Purple;
      }
   }

   if(purple == NULL || !purple.Into())
      return false;

   if(!isWorkTimeNow)
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Weekend && ((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 18) || datetimeNow.day_of_week == 6))
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Summer && (datetimeNow.mon >= 7 && datetimeNow.mon <= 8))
      return false;

   if(MA_240.MA(purple.Length()) - bb_120.Upper(1) > PointATR(_paramExpert.GetSetParam().MA240_break))
      return false;

   if(Bar(1). Close() - Bar(1).Open() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;

   if(Bar(1).Close() - bb_120.Upper(1) > PointATR(_paramExpert.GetSetParam().BorderHighFromLevel))
      return false;

   if(Bar(1).Close() - bb_120.Upper(1) < PointATR(_paramExpert.GetSetParam().BorderLowFromLevel))
      return false;


   //if(bb_120.Middle(bb_120.IndexMaxMA(200)) - bb_120.Middle(1) > PointATR(test1))
   //   return false; 
   
   
   //if(ATR_P(1) > test1)
   //   return false;
// Filters

//   if(bb_120_M5.Delta(purple.Length()) > PointATR(750))
//      return false;
//
//   if(BB_120_M1.Delta(purple.Length()) > PointATR(550))
//      return false;
//
//   if(bb_120.Delta(purple.Length()) > PointATR(6000))
//      return false;
//
   //if(bb_120.Upper(purple.Length()) - BB_120_H4.Middle(purple.Length()) < PointATR(-1200))
   //   return false;

   //if(bb_120.Upper(purple.Length()) - BB_120_H1.Middle(purple.Length()) < PointATR(-400))
   //   return false;

//   if(maxVolM15(100,1) > PointATR(1600))
//      return false;
   
// Signal

   if(close_Bar_over == 1 && sum_Bar_over > PointATR(_paramExpert.GetSetParam().bar1_break))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && purple.Length() == 1) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (purple.Length() == 1 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 2 && sum_Bar_over > PointATR(_paramExpert.GetSetParam().bar2_break))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && purple.Length() <= 5) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (purple.Length() <= 5 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 3 && sum_Bar_over > PointATR(_paramExpert.GetSetParam().bar3_break))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && purple.Length() <= 5) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (purple.Length() <= 5 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 4 && sum_Bar_over > PointATR(_paramExpert.GetSetParam().bar4_break))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && purple.Length() <= 5) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (purple.Length() <= 5 && purple.Length() == InpNumberBarPrint)))
         return true;
   }


   return false;
}


bool CSignalBreak:: MainEntryConditionsShort()
{
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120_H1 = ExtExpert.GetBB_1440_M5();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();
   CCustomBB* BB_120_H4 = ExtExpert.GetBB_120_H4();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBear;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   else
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   if(purple.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   _levelShort = bb_120.Lower(1);

   double max_Lower_Purple = INT_MIN;
   for(int i = 1; i <= purple.Length() + 1; i++)
   {
      max_Lower_Purple = MathMax(bb_120.Lower(i),max_Lower_Purple);
   }

   int close_Bar_under = 0;
   double sum_Bar_under = 0;
   
   for(int i = 1; i <= purple.Length();i++)
     {
         if(Bar(i).Close() < max_Lower_Purple)
           {
            sum_Bar_under = sum_Bar_under + max_Lower_Purple - Bar(i).Close();
            close_Bar_under = close_Bar_under + 1;
           }
     }

   if(purple == NULL || !purple.Into())
      return false;

   if(!isWorkTimeNow)
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Weekend && ((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 18) || datetimeNow.day_of_week == 6))
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Summer && (datetimeNow.mon >= 7 && datetimeNow.mon <= 8))
      return false;

   if(bb_120.Lower(1) - MA_240.MA(purple.Length()) > PointATR(_paramExpert.GetSetParam().MA240_break))
      return false;

   if(Bar(1).Open() - Bar(1). Close() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;

   if(bb_120.Lower(1) - Bar(1).Close() > PointATR(_paramExpert.GetSetParam().BorderHighFromLevel))
      return false;

   if(bb_120.Lower(1) - Bar(1).Close() < PointATR(_paramExpert.GetSetParam().BorderLowFromLevel))
      return false;
   
   //if(bb_120.Middle(1) - bb_120.Middle(bb_120.IndexMinMA(200)) > PointATR(test1))
   //   return false;
      
   //if(ATR_P(1) > test1)
   //   return false;
//
//   if(ATR_P(1) < 2)
//      return false;
      
// Filters


//   if(bb_120_M5.Delta(purple.Length()) > PointATR(750))
//      return false;
//
//   if(BB_120_M1.Delta(purple.Length()) > PointATR(550))
//      return false;
//
//   if(bb_120.Delta(purple.Length()) > PointATR(6000))
//      return false;

   //if(BB_120_H1.Middle(purple.Length()) - bb_120.Lower(purple.Length()) < PointATR(-400))
   //   return false;

// Signal

   if(close_Bar_under == 1 && sum_Bar_under > PointATR(_paramExpert.GetSetParam().bar1_break))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && purple.Length() == 1) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (purple.Length() == 1 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 2 && sum_Bar_under > PointATR(_paramExpert.GetSetParam().bar2_break))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && purple.Length() <= 5) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (purple.Length() <= 5 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 3 && sum_Bar_under > PointATR(_paramExpert.GetSetParam().bar3_break))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && purple.Length() <= 5) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (purple.Length() <= 5 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 4 && sum_Bar_under > PointATR(_paramExpert.GetSetParam().bar4_break))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && purple.Length() <= 5) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (purple.Length() <= 5 && purple.Length() == InpNumberBarPrint)))
         return true;
   }


   return false;
}

input double InpTreshold_az = 0.5;

bool CSignalBreak::CheckModels(string direct)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
      _F_ML.SetValueFilterForLong();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBear;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
      _F_ML.SetValueFilterForShort();
   }
   else
   {
      return false;
   }

   if (purpleLength < 1)
      return false;

   int totalCountModel = 0;
   double totalPredictModel = 0;
   int countTarget;
   pred_tar outPredTar[];

   _arrayXGB.PredictNorm(purpleLength, _F_ML, outPredTar);
   countTarget = ArraySize(outPredTar);
   for(int i = 0; i < countTarget; i++)
   {
      totalCountModel += outPredTar[i].CountModels;
      totalPredictModel += outPredTar[i].Predict;
   }

   _arrayRF.PredictNorm(purpleLength, _F_ML, outPredTar);
   countTarget = ArraySize(outPredTar);
   for(int i = 0; i < countTarget; i++)
   {
      totalCountModel += outPredTar[i].CountModels;
      totalPredictModel += outPredTar[i].Predict;
   }


   bool result = (totalCountModel == 0) ? false :((totalPredictModel / totalCountModel) > InpTreshold_az);

   return result;
}


double CSignalBreak::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return (avAvSumGBM * (avAvSumGBM > 0 ? 1 : 0) + avAvSumRF * (avAvSumRF > 0 ? 1 : 0) + avAvSumXGB * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBreak::Check(string direct)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBear;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else
   {
      return false;
   }

   if (purpleLength < 1)
      return false;

   bool result = false;

   if(direct == "Long")
   {
      result = _F_Super.CArrFilter::CheckLong(purpleLength);
   } else
   if(direct == "Short")
   {
      result = _F_Super.CArrFilter::CheckShort(purpleLength);
   }

   return result;
}


CArea* CSignalBreak::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   if(purple == NULL || !purple.Into())
      return NULL;

   return purple;
}


CArea* CSignalBreak::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBear;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   if(purple == NULL || !purple.Into())
      return NULL;

   return purple;
}

#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBreakM5.mqh"

#include "Filters\BreakM5BaseFiltersAll.mqh"
#include "Filters\BreakM5BaseFiltersML.mqh"

//#include "Models\USDJPY\ModelsUSDJPY.mqh"

class CSignalBreakM5 : public CSignal
{
   public: CSignalBreakM5(CConfig* paramExpert);
   public: ~CSignalBreakM5(void){};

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


void CSignalBreakM5::CreatNewFields()
{
   _F_All = new CBreakM5BaseFiltersAll();
   _F_ML = new CBreakM5BaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CBreakM5GBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CBreakM5USDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CBreakM5EURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CBreakM5EURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CBreakM5BTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CBreakM5AUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CBreakM5ETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CBreakM5EURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CBreakM5DAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CBreakM5GOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CBreakM5NIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CBreakM5NQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CBreakM5NZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CBreakM5SILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CBreakM5SPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CBreakM5TESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CBreakM5USDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CBreakM5WTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CBreakM5GBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


void CSignalBreakM5::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBreakM5_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBreakM5_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBreakM5_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBreakM5_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBreakM5_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBreakM5_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelBreakM5_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBreakM5_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBreakM5_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBreakM5_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBreakM5_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBREAKM5_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalBreakM5::CSignalBreakM5(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalBreakM5:: MainEntryConditionsLong()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB* bb_360_M5 = ExtExpert.GetBB_360_M5();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomMA* MA_240_M5 = ExtExpert.GetMA_240_M5();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_1440_M5();

   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM5;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   CArrayRed *arrayWaveBull = ExtExpert.arrayWaveBullM5;
   CRedBull *waveBull = arrayWaveBull.At(arrayWaveBull.Total() - 1);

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

   double min_Upper_Purple = INT_MAX;
   for(int i = 1; i <= purple.Length() + 1; i++)
   {
      min_Upper_Purple = MathMin(bb_120.Upper(i),min_Upper_Purple);
   }

   int close_Bar_over = 0;
   double sum_Bar_over = 0;
   for(int i = 1; i <= purple.Length();i++)
   {
      if(Bar_M5(i).Close() > min_Upper_Purple)
      {
         close_Bar_over += 1;
         sum_Bar_over = sum_Bar_over + Bar_M5(i).Close() - min_Upper_Purple;
      }
   }

   if(purple == NULL || !purple.Into())
      return false;

   if(!isWorkTimeNow)
      return false;

   if(Bar_M5(1).Close() - Bar_M5(1).Open() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;
      
   if(MA_240_M5.MA(purple.Length()) - bb_120.Upper(1) > PointATR(_paramExpert.GetSetParam().MA240_break))
      return false;
   
   if(Bar_M5(1).Close() - bb_120.Upper(purple.Length()) > PointATR(_paramExpert.GetSetParam().BorderHighFromLevel))
      return false;

   if(Bar_M5(1).Close() < bb_120.Upper(1) + PointATR(_paramExpert.GetSetParam().BorderLowFromLevel))
      return false;

//   if(ATR_P(1) < 6 && ((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 22)|| datetimeNow.day_of_week == 6))
//      return false;
//
//   if(datetimeNow.mon == 12 && datetimeNow.day >= 22)
//      return false;

// Filters

   //if(bb_120.IndexTouchLowerTop() > 250)
   //   return false;
//
//   if(MA_240_M5.IndexTouchTop() > 200)
//      return false;
//
//   if(bb_120.Delta(purple.Length()) > PointATR(1000))
//      return false;
//
//   if(BB_120_M1.Delta(purple.Length()) > PointATR(900))//400
//      return false;
//
//   if(bb_360_M5.Delta(purple.Length()) > PointATR(1200))
//      return false;
//
//   if(bb_120.Upper(purple.Length()) - bb_360_M5.Middle(purple.Length()) < PointATR(-200))
//      return false;
//
//   if(bb_120.Upper(purple.Length()) - BB_120H1.Middle(purple.Length()) < PointATR(-1500))
//      return false;
//
    //if(maxVolM5(test2,1) > PointATR(test1))
    //  return false;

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


bool CSignalBreakM5:: MainEntryConditionsShort()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB* bb_360_M5 = ExtExpert.GetBB_360_M5();
   CCustomMA* MA_240_M5 = ExtExpert.GetMA_240_M5();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_1440_M5();

   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM5;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();
   CArrayRed *arrayWaveBear = ExtExpert.arrayWaveBearM5;
   CRedBear *waveBear = arrayWaveBear.At(arrayWaveBear.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   else
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   double max_Lower_Purple = INT_MIN;
   for(int i = 1; i <= purple.Length() + 1; i++)
   {
      max_Lower_Purple = MathMax(bb_120.Lower(i),max_Lower_Purple);
   }

   if(purple.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   int close_Bar_under = 0;
   double sum_Bar_under = 0;

   for(int i = 1; i <= purple.Length();i++)
   {
      if(Bar_M5(i).Close() < max_Lower_Purple)
      {
         sum_Bar_under = sum_Bar_under + max_Lower_Purple - Bar_M5(i).Close();
         close_Bar_under = close_Bar_under + 1;
      }
   }

   if(purple == NULL || !purple.Into())
      return false;

   if(!isWorkTimeNow)
      return false;

   if(Bar_M5(1).Open() - Bar_M5(1). Close() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;
      
   if(bb_120.Lower(1) - MA_240_M5.MA(purple.Length()) > PointATR(_paramExpert.GetSetParam().MA240_break))
      return false;

   if(bb_120.Lower(purple.Length()) - Bar_M5(1).Close() > PointATR(_paramExpert.GetSetParam().BorderHighFromLevel))
      return false;

   if(Bar_M5(1).Close() > bb_120.Lower(1) - PointATR(_paramExpert.GetSetParam().BorderLowFromLevel))
      return false;

//   if(ATR_P(1) < 6 && ((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 22)|| datetimeNow.day_of_week == 6))
//      return false;
//
//   if(datetimeNow.mon == 12 && datetimeNow.day >= 22)
//      return false;

// Filters

   //if(bb_120.IndexTouchUpperBottom() > 250)
   //   return false;
//
//   if(MA_240_M5.IndexTouchBottom() > 200)
//      return false;
//
//   if(bb_120.Delta(purple.Length()) > PointATR(1000))
//      return false;
//
//   if(BB_120_M1.Delta(purple.Length()) > PointATR(900))
//      return false;
//
//   if(bb_360_M5.Delta(purple.Length()) > PointATR(1200))
//      return false;
//
//   if(bb_360_M5.Middle(purple.Length()) - bb_120.Lower(purple.Length()) < PointATR(-200))
//      return false;
//
//   if(BB_120H1.Middle(purple.Length()) - bb_120.Lower(purple.Length()) < PointATR(-1500))
//      return false;

   //if(maxVolM5(test2,1) >= PointATR(test1))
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


bool CSignalBreakM5::CheckModels(string direct)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM5;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM5;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else
   {
      return false;
   }

   if (purpleLength < 1)
      return false;

   pred_tar outPredTar[];
   _arrayXGB.PredictNorm(purpleLength, _F_All, outPredTar);

   bool result = (outPredTar[0].CountModels == 0) ? false :((outPredTar[0].Predict / outPredTar[0].CountModels) > InpTreshold_az);

   return result;
}


double CSignalBreakM5::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0)  + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBreakM5::Check(string direct)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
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


CArea* CSignalBreakM5::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM5;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   if(purple == NULL || !purple.Into())
      return NULL;

   return purple;
}


CArea* CSignalBreakM5::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM5;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   if(purple == NULL || !purple.Into())
      return NULL;

   return purple;
}

#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBreakM5.mqh"

//#include "Models\GBPUSD\ModelsGBPUSD.mqh"

class CSignalBreakM5 : public CSignal
{
   public: CSignalBreakM5(CConfig* paramExpert);
   public: ~CSignalBreakM5(void){};

   private: bool MainEntryConditionsLong();
   private: bool MainEntryConditionsShort();
   private: virtual void CreatNewFields();
   private: virtual void CreatModel();
   public: virtual bool CheckModels(string direct);
   public: virtual bool CheckFType2(string direct, bool isS1 = false);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);
   protected: virtual CArea* GetAreaOpenDealLong();
   protected: virtual CArea* GetAreaOpenDealShort();
};


void CSignalBreakM5::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CBreakM5GBPUSD_Filters();
      _FArt = new CBreakM5GBPUSD_FiltersType2();
      _FArtS1 = new CBreakM5GBPUSD_FiltersS1Type2();
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CBreakM5USDJPY_Filters();
      _FArt = new CBreakM5USDJPY_FiltersType2();
      _FArtS1 = new CBreakM5USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CBreakM5EURUSD_Filters();
      _FArt = new CBreakM5EURUSD_FiltersType2();
      _FArtS1 = new CBreakM5EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CBreakM5EURGBP_Filters();
      _FArt = new CBreakM5EURGBP_FiltersType2();
      _FArtS1 = new CBreakM5EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CBreakM5BTCUSD_Filters();
      _FArt = new CBreakM5BTCUSD_FiltersType2();
      _FArtS1 = new CBreakM5BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CBreakM5AUDUSD_Filters();
      _FArt = new CBreakM5AUDUSD_FiltersType2();
      _FArtS1 = new CBreakM5AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CBreakM5ETHUSD_Filters();
      _FArt = new CBreakM5ETHUSD_FiltersType2();
      _FArtS1 = new CBreakM5ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CBreakM5EURCHF_Filters();
      _FArt = new CBreakM5EURCHF_FiltersType2();
      _FArtS1 = new CBreakM5EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CBreakM5DAX_Filters();
      _FArt = new CBreakM5DAX_FiltersType2();
      _FArtS1 = new CBreakM5DAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CBreakM5GOLD_Filters();
      _FArt = new CBreakM5GOLD_FiltersType2();
      _FArtS1 = new CBreakM5GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CBreakM5NIKK225_Filters();
      _FArt = new CBreakM5NIKK225_FiltersType2();
      _FArtS1 = new CBreakM5NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CBreakM5NQ100_Filters();
      _FArt = new CBreakM5NQ100_FiltersType2();
      _FArtS1 = new CBreakM5NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CBreakM5NZDUSD_Filters();
      _FArt = new CBreakM5NZDUSD_FiltersType2();
      _FArtS1 = new CBreakM5NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CBreakM5SILVER_Filters();
      _FArt = new CBreakM5SILVER_FiltersType2();
      _FArtS1 = new CBreakM5SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {

      _F = new CBreakM5SPX500_Filters();
      _FArt = new CBreakM5SPX500_FiltersType2();
      _FArtS1 = new CBreakM5SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CBreakM5TESLA_Filters();
      _FArt = new CBreakM5TESLA_FiltersType2();
      _FArtS1 = new CBreakM5TESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CBreakM5USDCAD_Filters();
      _FArt = new CBreakM5USDCAD_FiltersType2();
      _FArtS1 = new CBreakM5USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CBreakM5WTI_Filters();
      _FArt = new CBreakM5WTI_FiltersType2();
      _FArtS1 = new CBreakM5WTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CBreakM5GBPJPY_Filters();
      _FArt = new CBreakM5GBPJPY_FiltersType2();
      _FArtS1 = new CBreakM5GBPJPY_FiltersS1Type2();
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
   //if(InpSymbol == USDJPY) {CreatModelBreakM5_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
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
   CCustomMA* MA_240_M5 = ExtExpert.GetMA_240_M5();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_1440_M5();

   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM5;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkHours = datetimeNow.hour >= 0 && datetimeNow.hour <= 23;

   if(!isWorkHours)
      return false;

   if(purple == NULL || !purple.Into())
      return false;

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

   if(MA_240_M5.MA(purple.Length()) - bb_120.Upper(purple.Length()) > PointATR(-50))
      return false;

   if(bb_120.Delta(purple.Length()) > PointATR(1800))
      return false;

   if(Bar_M5(1).Close() - bb_120.Upper(purple.Length()) > PointATR(250))
      return false;

   if(Bar_M5(1).Close() < bb_120.Upper(1) + PointATR(20))
      return false;

   if(Bar_M5(1).Low() - bb_120.Upper(1) > PointATR(80))
      return false;

   if((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 22)|| datetimeNow.day_of_week == 6)
      return false;

// Signal

   if(close_Bar_over == 1 && sum_Bar_over > PointATR(100))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 1) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 1 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 2 && sum_Bar_over > PointATR(160))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 7) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 7 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 3 && sum_Bar_over > PointATR(60))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 7) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 7 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 4 && sum_Bar_over > PointATR(80))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 7) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 7 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 5 && sum_Bar_over > PointATR(200))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 7) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 7 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(Bar_M5(1).IsBull() && Bar_M5(2).IsBull() && close_Bar_over == 2 && sum_Bar_over > PointATR(100))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() == 2) || ((_F._modeNEW == _PRINT) && (purple.Length() == 2 && purple.Length() == InpNumberBarPrint)))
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

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkHours = datetimeNow.hour >= 0 && datetimeNow.hour <= 23;

   if(!isWorkHours)
      return false;

   if(purple == NULL || !purple.Into())
      return false;

   double max_Lower_Purple = INT_MIN;
   for(int i = 1; i <= purple.Length() + 2; i++)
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

   if(bb_120.Lower(purple.Length()) - MA_240_M5.MA(purple.Length()) > PointATR(-50))
      return false;

   if(bb_120.Delta(purple.Length()) > PointATR(1800))
      return false;

   if(bb_120.Lower(purple.Length()) - Bar_M5(1).Close() > PointATR(250))
      return false;

   if(Bar_M5(1).Close() > bb_120.Lower(1) - PointATR(20))
      return false;

   if(bb_120.Lower(1) - Bar_M5(1).High() > PointATR(80))
      return false;

   if((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 22)|| datetimeNow.day_of_week == 6)
      return false;

// Signal

   if(close_Bar_under == 1 && sum_Bar_under > PointATR(100))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 1) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 1 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 2 && sum_Bar_under > PointATR(160))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 7) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 7 && purple.Length() == InpNumberBarPrint)))
         return true;
   }
   
   if(close_Bar_under == 3 && sum_Bar_under > PointATR(60))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 7) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 7 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 4 && sum_Bar_under > PointATR(80))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 7) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 7 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 5 && sum_Bar_under > PointATR(200))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 7) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 7 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(Bar_M5(1).IsBear() && Bar_M5(2).IsBear() && close_Bar_under == 2 && sum_Bar_under > PointATR(100))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() == 2) || ((_F._modeNEW == _PRINT) && (purple.Length() == 2 && purple.Length() == InpNumberBarPrint)))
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

   double value = 0;
   double sumGbm = 0;
   double aversumGbm = 0;
   if(purpleLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(purpleLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(purpleLength - 1)).At(i)).Predict(_F);
         AddValuePredictAllModels(value);
         sumGbm += value;
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / ((CArrayObj*)_arrayGBM.At(purpleLength - 1)).Total();
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   if(purpleLength <= _arrayRF.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayRF.At(purpleLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayRF.At(purpleLength - 1)).At(i)).Predict(_F);
         AddValuePredictAllModels(value);
         sumRf += value;
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / ((CArrayObj*)_arrayRF.At(purpleLength - 1)).Total();
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   if(purpleLength <= _arrayXGB.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(purpleLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(purpleLength - 1)).At(i)).Predict(_F);
         AddValuePredictAllModels(value);
         sumXgb += value;
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(purpleLength - 1)).Total();
      }
   }


   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,purpleLength);
      _arrLongPredRF.Add(averSumRf,purpleLength);
      _arrLongPredXGB.Add(averSumXgb,purpleLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,purpleLength);
      _arrShortPredRF.Add(averSumRf,purpleLength);
      _arrShortPredXGB.Add(averSumXgb,purpleLength);
   }

   int existModelsGBM = (aversumGbm > 0 ? 1 : 0);
   int existModelsRF = (averSumRf > 0 ? 1 : 0);
   int existModelsXGB = (averSumXgb > 0 ? 1 : 0);

   if(existModelsGBM + existModelsRF + existModelsXGB <= 0)
   {
      return false;
   }

   bool result = false;
   bool result1 = false;
   bool result2 = false;
   bool result3 = false;

   //Aver 2 bars
   result1 = GetAverPredPrevBar(direct,purpleLength,4,2) > InpTreshold1;
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,purpleLength,6,3) > InpTreshold2;
   //Aver 5 bars
   result3 = GetAverPredPrevBar(direct,purpleLength,10,5) > InpTreshold3;

   result = result1 || result2 || result3;
   if (result)
   {
      return result;
   }

   result = CheckAllModelsTreshold(InpTreshold3, InpTreshold4);
   if (result)
   {
      return result;
   }

   return false;
}


double CSignalBreakM5::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) / 0.7  + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) / 0.8 + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0) / 0.65) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBreakM5::CheckFType2(string direct, bool isS1 = false)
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

   bool result = false;
   if(isS1)
   {
      if(direct == "Long")
      {
         result = _FArtS1.CArrFilter::CheckLongType2(purpleLength);
      }
      if(direct == "Short")
      {
         result = _FArtS1.CArrFilter::CheckShortType2(purpleLength);
      }
   } else {
      if(direct == "Long")
      {
         result = _FArt.CArrFilter::CheckLongType2(purpleLength);
      }
      if(direct == "Short")
      {
         result = _FArt.CArrFilter::CheckShortType2(purpleLength);
      }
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

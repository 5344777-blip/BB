#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBreak.mqh"
//#include "Filters\BreakBaseS0.mqh"
//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"

class CSignalBreak : public CSignal
{
   public:CSignalBreak(CConfig* paramExpert);
   public:~CSignalBreak(void){};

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


void CSignalBreak::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CBreakGBPUSD_Filters();
      _FArt = new CBreakGBPUSD_FiltersType2();
      _FArtS1 = new CBreakGBPUSD_FiltersS1Type2();
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CBreakUSDJPY_Filters();
      _FArt = new CBreakUSDJPY_FiltersType2();
      _FArtS1 = new CBreakUSDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CBreakEURUSD_Filters();
      _FArt = new CBreakEURUSD_FiltersType2();
      _FArtS1 = new CBreakEURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CBreakEURGBP_Filters();
      _FArt = new CBreakEURGBP_FiltersType2();
      _FArtS1 = new CBreakEURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CBreakBTCUSD_Filters();
      _FArt = new CBreakBTCUSD_FiltersType2();
      _FArtS1 = new CBreakBTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CBreakAUDUSD_Filters();
      _FArt = new CBreakAUDUSD_FiltersType2();
      _FArtS1 = new CBreakAUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CBreakETHUSD_Filters();
      _FArt = new CBreakETHUSD_FiltersType2();
      _FArtS1 = new CBreakETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CBreakEURCHF_Filters();
      _FArt = new CBreakEURCHF_FiltersType2();
      _FArtS1 = new CBreakEURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CBreakDAX_Filters();
      _FArt = new CBreakDAX_FiltersType2();
      _FArtS1 = new CBreakDAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CBreakGOLD_Filters();
      _FArt = new CBreakGOLD_FiltersType2();
      _FArtS1 = new CBreakGOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CBreakNIKK225_Filters();
      _FArt = new CBreakNIKK225_FiltersType2();
      _FArtS1 = new CBreakNIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CBreakNQ100_Filters();
      _FArt = new CBreakNQ100_FiltersType2();
      _FArtS1 = new CBreakNQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CBreakNZDUSD_Filters();
      _FArt = new CBreakNZDUSD_FiltersType2();
      _FArtS1 = new CBreakNZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CBreakSILVER_Filters();
      _FArt = new CBreakSILVER_FiltersType2();
      _FArtS1 = new CBreakSILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CBreakSPX500_Filters();
      _FArt = new CBreakSPX500_FiltersType2();
      _FArtS1 = new CBreakSPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CBreakTESLA_Filters();
      _FArt = new CBreakTESLA_FiltersType2();
      _FArtS1 = new CBreakTESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CBreakUSDCAD_Filters();
      _FArt = new CBreakUSDCAD_FiltersType2();
      _FArtS1 = new CBreakUSDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CBreakWTI_Filters();
      _FArt = new CBreakWTI_FiltersType2();
      _FArtS1 = new CBreakWTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CBreakGBPJPY_Filters();
      _FArt = new CBreakGBPJPY_FiltersType2();
      _FArtS1 = new CBreakGBPJPY_FiltersS1Type2();
      return;
   }
}


void CSignalBreak::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBreak_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBreak_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBreak_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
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
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBull;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();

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
   for(int i = 1; i <= purple.Length() + 2; i++)
   {
      min_Upper_Purple = MathMin(bb_120.Upper(i),min_Upper_Purple);
   }

   int close_Bar_over = 0;
   double sum_Bar_over = 0;
   
   for(int i = 1; i <= purple.Length();i++)
     {
         if(Bar(i).Close() > min_Upper_Purple)
           {
            close_Bar_over += 1;
            sum_Bar_over = sum_Bar_over + Bar(i).Close() - min_Upper_Purple;
           }
     }

   if(MA_240.MA(purple.Length()) - bb_120.Upper(purple.Length()) > PointATR(-140))
      return false;

   if(bb_120.Delta(purple.Length()) > PointATR(1600))
      return false;

   if(Bar(1).Close() - bb_120.Upper(purple.Length()) > PointATR(350))
      return false;

   if(Bar(1).Close() - bb_120.Upper(1) < PointATR(20))
      return false;

   if(Bar(1).Low() - bb_120.Upper(1) > PointATR(160))
      return false;

   if(datetimeNow.day_of_week == 6)
      return false;

   if(datetimeNow.day_of_week == 0 && datetimeNow.hour <= 16)
      return false;

// Signal

   if(close_Bar_over == 1 && sum_Bar_over > PointATR(80))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 1) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 1 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 2 && sum_Bar_over > PointATR(150))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 8) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 8 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 3 && sum_Bar_over > PointATR(350))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 8) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 8 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 4 && sum_Bar_over > PointATR(150))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 8) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 8 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_over == 5 && sum_Bar_over > PointATR(200))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 8) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 8 && purple.Length() == InpNumberBarPrint)))
         return true;
   }
   
   if(Bar(1).IsBull() && Bar(2).IsBull() && close_Bar_over == 2 && sum_Bar_over > PointATR(150))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() == 2) || ((_F._modeNEW == _PRINT) && (purple.Length() == 2 && purple.Length() == InpNumberBarPrint)))
         return true;
   }


   return false;
}


bool CSignalBreak:: MainEntryConditionsShort()
{
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBear;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkHours = datetimeNow.hour >= 0 && datetimeNow.hour <= 23;

   if(!isWorkHours)
      return false;

   if(purple == NULL || !purple.Into())
      return false;

   if(purple.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }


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
         if(Bar(i).Close() < max_Lower_Purple)
           {
            sum_Bar_under = sum_Bar_under + max_Lower_Purple - Bar(i).Close();
            close_Bar_under = close_Bar_under + 1;
           }
     }

   if(bb_120.Lower(purple.Length()) - MA_240.MA(purple.Length()) > PointATR(-140))
      return false;

   if(bb_120.Delta(purple.Length()) > PointATR(1600))
      return false;

   if(bb_120.Lower(purple.Length()) - Bar(1).Close() > PointATR(350))
      return false;

   if(bb_120.Lower(1) - Bar(1).Close() < PointATR(20))
      return false;

   if(bb_120.Lower(1) - Bar(1).High() > PointATR(160))
      return false;

   if(datetimeNow.day_of_week == 6)
      return false;

   if(datetimeNow.day_of_week == 0 && datetimeNow.hour <= 16)
      return false;

// Signal

   if(close_Bar_under == 1 && sum_Bar_under > PointATR(80))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 1) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 1 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 2 && sum_Bar_under > PointATR(150))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 8) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 8 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 3 && sum_Bar_under > PointATR(350))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 8) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 8 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 4 && sum_Bar_under > PointATR(150))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 8) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 8 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(close_Bar_under == 5 && sum_Bar_under > PointATR(200))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() <= 8) || ((_F._modeNEW == _PRINT) && (purple.Length() <= 8 && purple.Length() == InpNumberBarPrint)))
         return true;
   }

   if(Bar(1).IsBear() && Bar(2).IsBear() && close_Bar_under == 2 && sum_Bar_under > PointATR(150))
   {
      if(((_F._modeNEW != _PRINT) && purple.Length() == 2) || ((_F._modeNEW == _PRINT) && (purple.Length() == 2 && purple.Length() == InpNumberBarPrint)))
         return true;
   }


   return false;
}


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

//   if(InpSymbol == GBPUSD)
//   {
//      double treshold1 = 0;
//      bool result = (aversumGbm/0.7  +  averSumRf/0.8 + averSumXgb/0.65) / 3 > treshold1;
//      if (result)
//      {
//         return result;
//      }
//
//      if(isLengthAverPredBiggerOneBar)
//      {
//         if(purpleLength > 2)
//         {
//            double treshold2 = 0;
//            return ((avAvSumGBM/0.7  + avAvSumRF/0.8 + avAvSumXGB/0.65) / 3 > treshold2);
//         }
//      }
//
//      return false;
//   }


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


double CSignalBreak::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM - 0.25) * (avAvSumGBM > 0 ? 1 : 0) / 0.5  + (avAvSumRF - 0.15) * (avAvSumRF > 0 ? 1 : 0) / 0.7 + (avAvSumXGB - 0.32) * (avAvSumXGB > 0 ? 1 : 0) / 0.36) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBreak::CheckFType2(string direct, bool isS1 = false)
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

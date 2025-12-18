#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBreakM30.mqh"

//#include "Models\GBPUSD\ModelsGBPUSD.mqh"


class CSignalBreakM30 : public CSignal
{
   public: CSignalBreakM30(CConfig* paramExpert);
   public: ~CSignalBreakM30(void){};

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


void CSignalBreakM30::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CBreakM30GBPUSD_Filters();
      _FArt = new CBreakM30GBPUSD_FiltersType2();
      _FArtS1 = new CBreakM30GBPUSD_FiltersS1Type2();
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CBreakM30USDJPY_Filters();
      _FArt = new CBreakM30USDJPY_FiltersType2();
      _FArtS1 = new CBreakM30USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CBreakM30EURUSD_Filters();
      _FArt = new CBreakM30EURUSD_FiltersType2();
      _FArtS1 = new CBreakM30EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CBreakM30EURGBP_Filters();
      _FArt = new CBreakM30EURGBP_FiltersType2();
      _FArtS1 = new CBreakM30EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CBreakM30BTCUSD_Filters();
      _FArt = new CBreakM30BTCUSD_FiltersType2();
      _FArtS1 = new CBreakM30BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CBreakM30AUDUSD_Filters();
      _FArt = new CBreakM30AUDUSD_FiltersType2();
      _FArtS1 = new CBreakM30AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CBreakM30ETHUSD_Filters();
      _FArt = new CBreakM30ETHUSD_FiltersType2();
      _FArtS1 = new CBreakM30ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CBreakM30EURCHF_Filters();
      _FArt = new CBreakM30EURCHF_FiltersType2();
      _FArtS1 = new CBreakM30EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CBreakM30DAX_Filters();
      _FArt = new CBreakM30DAX_FiltersType2();
      _FArtS1 = new CBreakM30DAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CBreakM30GOLD_Filters();
      _FArt = new CBreakM30GOLD_FiltersType2();
      _FArtS1 = new CBreakM30GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CBreakM30NIKK225_Filters();
      _FArt = new CBreakM30NIKK225_FiltersType2();
      _FArtS1 = new CBreakM30NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CBreakM30NQ100_Filters();
      _FArt = new CBreakM30NQ100_FiltersType2();
      _FArtS1 = new CBreakM30NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CBreakM30NZDUSD_Filters();
      _FArt = new CBreakM30NZDUSD_FiltersType2();
      _FArtS1 = new CBreakM30NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CBreakM30SILVER_Filters();
      _FArt = new CBreakM30SILVER_FiltersType2();
      _FArtS1 = new CBreakM30SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {

      _F = new CBreakM30SPX500_Filters();
      _FArt = new CBreakM30SPX500_FiltersType2();
      _FArtS1 = new CBreakM30SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CBreakM30TESLA_Filters();
      _FArt = new CBreakM30TESLA_FiltersType2();
      _FArtS1 = new CBreakM30TESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CBreakM30USDCAD_Filters();
      _FArt = new CBreakM30USDCAD_FiltersType2();
      _FArtS1 = new CBreakM30USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CBreakM30WTI_Filters();
      _FArt = new CBreakM30WTI_FiltersType2();
      _FArtS1 = new CBreakM30WTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CBreakM30GBPJPY_Filters();
      _FArt = new CBreakM30GBPJPY_FiltersType2();
      _FArtS1 = new CBreakM30GBPJPY_FiltersS1Type2();
      return;
   }

}


void CSignalBreakM30::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBreakM30_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBreakM30_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBreakM30_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBreakM30_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBreakM30_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBreakM30_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelBreakM30_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBreakM30_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBreakM30_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBreakM30_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBreakM30_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBreakM30_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalBreakM30::CSignalBreakM30(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalBreakM30:: MainEntryConditionsLong()
{
   CCustomBB* bb_120_M30 = ExtExpert.GetBB_120_M30();
   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM30;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(purple == NULL || !purple.Into())
      return false;

   if(purple.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   bool isWorkHours = datetimeNow.hour >= 1 && datetimeNow.hour <= 22;

   if(isWorkHours && bb_120_M30.Upper(purple.Length()) - bb_120M15.MA(purple.Length()) >= PointATR(0) && bb_120_M30.Delta(purple.Length()) <= PointATR(500)  
      && Bar_M30(1).Close() >= bb_120_M30.Upper(1) && Bar_M30(1).Close() - bb_120_M30.Upper(purple.Length()) < PointATR(200))
   {
      if(Bar_M30(1).IsBull())
      {
         if(((_F._modeNEW != _PRINT) && purple.Length() <= 10) || ((_F._modeNEW == _PRINT) && (purple.Length() == InpNumberBarPrint)))
            return true;
         else
            return false;
      }
   }


   return false;
}


bool CSignalBreakM30:: MainEntryConditionsShort()
{
   CCustomBB* bb_120_M30 = ExtExpert.GetBB_120_M30();
   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM30;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkHours = datetimeNow.hour >= 1 && datetimeNow.hour <= 22;

   if(purple == NULL || !purple.Into())
      return false;

   if(purple.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   if(isWorkHours && bb_120M15.MA(purple.Length()) - bb_120_M30.Lower(purple.Length()) >= PointATR(0) && bb_120_M30.Delta(purple.Length()) <= PointATR(500) 
      && Bar_M30(1).Close() <= bb_120_M30.Lower(1) && bb_120_M30.Lower(purple.Length()) - Bar_M30(1).Close() < PointATR(200))
   {
      if(Bar_M30(1).IsBear())
      {
         if(((_F._modeNEW != _PRINT) && purple.Length() <= 10) || ((_F._modeNEW == _PRINT) && (purple.Length() == InpNumberBarPrint)))
            return true;
         else
            return false;
      }
   }


   return false;
}


bool CSignalBreakM30::CheckModels(string direct)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM30;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM30;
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


double CSignalBreakM30::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) / 0.7  + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) / 0.8 + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0) / 0.65) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBreakM30::CheckFType2(string direct, bool isS1 = false)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM30;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM30;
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


CArea* CSignalBreakM30::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM30;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   if(purple == NULL || !purple.Into())
      return NULL;

   return purple;
}


CArea* CSignalBreakM30::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM30;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   if(purple == NULL || !purple.Into())
      return NULL;

   return purple;
}

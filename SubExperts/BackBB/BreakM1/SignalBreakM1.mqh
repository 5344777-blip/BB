#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBreakM1.mqh"

//#include "Models\GBPUSD\ModelsGBPUSD.mqh"


class CSignalBreakM1 : public CSignal
{
   public: CSignalBreakM1(CConfig* paramExpert);
   public: ~CSignalBreakM1(void){};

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


void CSignalBreakM1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CBreakM1GBPUSD_Filters();
      _FArt = new CBreakM1GBPUSD_FiltersType2();
      _FArtS1 = new CBreakM1GBPUSD_FiltersS1Type2();
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CBreakM1USDJPY_Filters();
      _FArt = new CBreakM1USDJPY_FiltersType2();
      _FArtS1 = new CBreakM1USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CBreakM1EURUSD_Filters();
      _FArt = new CBreakM1EURUSD_FiltersType2();
      _FArtS1 = new CBreakM1EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CBreakM1EURGBP_Filters();
      _FArt = new CBreakM1EURGBP_FiltersType2();
      _FArtS1 = new CBreakM1EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CBreakM1BTCUSD_Filters();
      _FArt = new CBreakM1BTCUSD_FiltersType2();
      _FArtS1 = new CBreakM1BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CBreakM1AUDUSD_Filters();
      _FArt = new CBreakM1AUDUSD_FiltersType2();
      _FArtS1 = new CBreakM1AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CBreakM1ETHUSD_Filters();
      _FArt = new CBreakM1ETHUSD_FiltersType2();
      _FArtS1 = new CBreakM1ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CBreakM1EURCHF_Filters();
      _FArt = new CBreakM1EURCHF_FiltersType2();
      _FArtS1 = new CBreakM1EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CBreakM1DAX_Filters();
      _FArt = new CBreakM1DAX_FiltersType2();
      _FArtS1 = new CBreakM1DAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CBreakM1GOLD_Filters();
      _FArt = new CBreakM1GOLD_FiltersType2();
      _FArtS1 = new CBreakM1GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CBreakM1NIKK225_Filters();
      _FArt = new CBreakM1NIKK225_FiltersType2();
      _FArtS1 = new CBreakM1NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CBreakM1NQ100_Filters();
      _FArt = new CBreakM1NQ100_FiltersType2();
      _FArtS1 = new CBreakM1NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CBreakM1NZDUSD_Filters();
      _FArt = new CBreakM1NZDUSD_FiltersType2();
      _FArtS1 = new CBreakM1NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CBreakM1SILVER_Filters();
      _FArt = new CBreakM1SILVER_FiltersType2();
      _FArtS1 = new CBreakM1SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {

      _F = new CBreakM1SPX500_Filters();
      _FArt = new CBreakM1SPX500_FiltersType2();
      _FArtS1 = new CBreakM1SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CBreakM1TESLA_Filters();
      _FArt = new CBreakM1TESLA_FiltersType2();
      _FArtS1 = new CBreakM1TESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CBreakM1USDCAD_Filters();
      _FArt = new CBreakM1USDCAD_FiltersType2();
      _FArtS1 = new CBreakM1USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CBreakM1WTI_Filters();
      _FArt = new CBreakM1WTI_FiltersType2();
      _FArtS1 = new CBreakM1WTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CBreakM1GBPJPY_Filters();
      _FArt = new CBreakM1GBPJPY_FiltersType2();
      _FArtS1 = new CBreakM1GBPJPY_FiltersS1Type2();
      return;
   }

}


void CSignalBreakM1::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBreakM1_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBreakM1_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBreakM1_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBreakM1_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBreakM1_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBreakM1_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelBreakM1_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBreakM1_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBreakM1_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBreakM1_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBreakM1_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBreakM1_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalBreakM1::CSignalBreakM1(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalBreakM1:: MainEntryConditionsLong()
{
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM1;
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

   if(isWorkHours && bb_120_M1.Upper(purple.Length()) - bb_120M15.MA(purple.Length()) >= PointATR(0) && bb_120_M1.Delta(purple.Length()) <= PointATR(500)  
      && Bar_M1(1).Close() >= bb_120_M1.Upper(1) && Bar_M1(1).Close() - bb_120_M1.Upper(purple.Length()) < PointATR(200))
   {
      if(Bar_M1(1).IsBull())
      {
         if(((_F._modeNEW != _PRINT) && purple.Length() <= 10) || ((_F._modeNEW == _PRINT) && (purple.Length() == InpNumberBarPrint)))
            return true;
         else
            return false;
      }
   }


   return false;
}


bool CSignalBreakM1:: MainEntryConditionsShort()
{
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();
   CCustomBB* bb_120M15 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM1;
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

   if(isWorkHours && bb_120M15.MA(purple.Length()) - bb_120_M1.Lower(purple.Length()) >= PointATR(0) && bb_120_M1.Delta(purple.Length()) <= PointATR(500) 
      && Bar_M1(1).Close() <= bb_120_M1.Lower(1) && bb_120_M1.Lower(purple.Length()) - Bar_M1(1).Close() < PointATR(200))
   {
      if(Bar_M1(1).IsBear())
      {
         if(((_F._modeNEW != _PRINT) && purple.Length() <= 10) || ((_F._modeNEW == _PRINT) && (purple.Length() == InpNumberBarPrint)))
            return true;
         else
            return false;
      }
   }


   return false;
}


bool CSignalBreakM1::CheckModels(string direct)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM1;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM1;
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


double CSignalBreakM1::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) / 0.7  + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) / 0.8 + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0) / 0.65) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBreakM1::CheckFType2(string direct, bool isS1 = false)
{
   int purpleLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM1;
      CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);
      purpleLength = purple.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM1;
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


CArea* CSignalBreakM1::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBullM1;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   if(purple == NULL || !purple.Into())
      return NULL;

   return purple;
}


CArea* CSignalBreakM1::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArraySubWave *arrayPurple = ExtExpert._arrayPurpleBearM1;
   CAreaWave* purple = arrayPurple.At(arrayPurple.Total() - 1);

   if(purple == NULL || !purple.Into())
      return NULL;

   return purple;
}

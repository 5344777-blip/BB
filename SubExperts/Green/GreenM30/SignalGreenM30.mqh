#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertGreenM30.mqh"
//#include "Models\AUDUSD\ModelsAUDUSD.mqh"
//#include "Models\BTCUSD\ModelsBTCUSD.mqh"
//#include "Models\ETHUSD\ModelsETHUSD.mqh"
//#include "Models\EURCHF\ModelsEURCHF.mqh"
//#include "Models\EURGBP\ModelsEURGBP.mqh"
//#include "Models\EURUSD\ModelsEURUSD.mqh"
//#include "Models\GBPJPY\ModelsGBPJPY.mqh"
//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\TESLA\ModelsTESLA.mqh"
//#include "Models\GOLD\ModelsGOLD.mqh"
//#include "Models\DAX\ModelsDAX.mqh"
//#include "Models\NZDUSD\ModelsNZDUSD.mqh"
//#include "Models\USDCAD\ModelsUSDCAD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"

class CSignalGreenM30 : public CSignal
{
   public: CSignalGreenM30(CConfig* paramExpert);
   public: ~CSignalGreenM30(){};

   private: bool MainEntryConditionsLong();
   private: bool MainEntryConditionsShort();

   private: virtual void CreatNewFields();
   private: virtual void CreatModel();
   public: virtual bool CheckModels(string direct);
   public: virtual bool CheckModelsTreshold(string direct, double treshold, double percentModels);
   public: virtual bool CheckFType2(string direct, bool isS1 = false);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);

   protected: virtual CArea* GetAreaOpenDealLong();
   protected: virtual CArea* GetAreaOpenDealShort();
};


void CSignalGreenM30::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelGreenM30_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelGreenM30_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelGreenM30_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelGreenM30_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelGreenM30_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelGreenM30_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelGreenM30_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelGreenM30_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelGreenM30_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelGreenM30_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelGreenM30_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelGreenM30_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


void CSignalGreenM30::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CGreenM30GBPUSD_Filters();
      _FArt = new CGreenM30GBPUSD_FiltersType2();
      _FArtS1 = new CGreenM30GBPUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CGreenM30USDJPY_Filters();
      _FArt = new CGreenM30USDJPY_FiltersType2();
      _FArtS1 = new CGreenM30USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CGreenM30EURUSD_Filters();
      _FArt = new CGreenM30EURUSD_FiltersType2();
      _FArtS1 = new CGreenM30EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CGreenM30EURGBP_Filters();
      _FArt = new CGreenM30EURGBP_FiltersType2();
      _FArtS1 = new CGreenM30EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CGreenM30BTCUSD_Filters();
      _FArt = new CGreenM30BTCUSD_FiltersType2();
      _FArtS1 = new CGreenM30BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CGreenM30AUDUSD_Filters();
      _FArt = new CGreenM30AUDUSD_FiltersType2();
      _FArtS1 = new CGreenM30AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CGreenM30ETHUSD_Filters();
      _FArt = new CGreenM30ETHUSD_FiltersType2();
      _FArtS1 = new CGreenM30ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CGreenM30EURCHF_Filters();
      _FArt = new CGreenM30EURCHF_FiltersType2();
      _FArtS1 = new CGreenM30EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CGreenM30GOLD_Filters();
      _FArt = new CGreenM30GOLD_FiltersType2();
      _FArtS1 = new CGreenM30GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CGreenM30NIKK225_Filters();
      _FArt = new CGreenM30NIKK225_FiltersType2();
      _FArtS1 = new CGreenM30NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CGreenM30NQ100_Filters();
      _FArt = new CGreenM30NQ100_FiltersType2();
      _FArtS1 = new CGreenM30NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CGreenM30NZDUSD_Filters();
      _FArt = new CGreenM30NZDUSD_FiltersType2();
      _FArtS1 = new CGreenM30NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CGreenM30SILVER_Filters();
      _FArt = new CGreenM30SILVER_FiltersType2();
      _FArtS1 = new CGreenM30SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CGreenM30SPX500_Filters();
      _FArt = new CGreenM30SPX500_FiltersType2();
      _FArtS1 = new CGreenM30SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CGreenM30USDCAD_Filters();
      _FArt = new CGreenM30USDCAD_FiltersType2();
      _FArtS1 = new CGreenM30USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CGreenM30WTI_Filters();
      _FArt = new CGreenM30WTI_FiltersType2();
      _FArtS1 = new CGreenM30WTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CGreenM30GBPJPY_Filters();
      _FArt = new CGreenM30GBPJPY_FiltersType2();
      _FArtS1 = new CGreenM30GBPJPY_FiltersS1Type2();
      return;
   }
}


CSignalGreenM30::CSignalGreenM30(CConfig* paramExpert) : CSignal(paramExpert)
{
   CreatNewFields();

   CreatModel();
}


bool CSignalGreenM30::MainEntryConditionsLong()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
   CMagentaBull* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   if(continueGreenM30 == NULL || !continueGreenM30.Into())
      return  false;

   if(lastMagenta == NULL)
      return  false;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);
   bool isWorkTimeNow = datetimeNow.hour >= 1 && datetimeNow.hour <= 21;

   if(!isWorkTimeNow)
      return false;

   if(!GreenM30.isStart || !GreenM30.isFinish)
      return false;

   if(wave.TotalGreenDays() >= 3)
      return false;
      
   bool isSpecial = false;
   isSpecial = continueGreenM30.IsSpecial();

   if(wave.Length() < 15)
      return false;

   if(Bar(1).Close() > bb_120.Upper(1))
      return false;

   if(continueGreenM30.IsStart() && continueGreenM30.Length() < 10)
      return true;


   return false;
}


bool CSignalGreenM30:: MainEntryConditionsShort()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
   CMagentaBear* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   if(continueGreenM30 == NULL || !continueGreenM30.Into())
      return  false;

   if(lastMagenta == NULL)
      return  false;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);
   bool isWorkTimeNow = datetimeNow.hour >= 2 && datetimeNow.hour <= 21;

   if(!isWorkTimeNow)
      return false;

   if(!GreenM30.isStart || !GreenM30.isFinish)
      return false;
   
   if(wave.TotalGreenDays() >= 3)
      return false;

   bool isSpecial = false;
   isSpecial = continueGreenM30.IsSpecial();

   if(wave.Length() < 15)
      return false;


   if(Bar(1).Close() < bb_120.Lower(1))
      return false;

   if(continueGreenM30.IsStart() && continueGreenM30.Length() < 10)
      return true;


   return false;
}


bool CSignalGreenM30::CheckModelsTreshold(string direct, double treshold, double percentModels)
{
   int continueGreenM30Length = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
      continueGreenM30Length = continueGreenM30.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
      continueGreenM30Length = continueGreenM30.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenM30Length < 1)
      return false;

   double value = 0;
   int numberModels = 0;
   int numberModelsBiggerTreshold = 0;
   if(continueGreenM30Length <= _arrayGBM.Total())
   {
      if((CArrayObj*)_arrayGBM.At(continueGreenM30Length - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(continueGreenM30Length - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayGBM.At(continueGreenM30Length - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayGBM.At(continueGreenM30Length - 1)).Total();
      }
   }

   if(continueGreenM30Length <= _arrayRF.Total())
   {
      if((CArrayObj*)_arrayRF.At(continueGreenM30Length - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayRF.At(continueGreenM30Length - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayRF.At(continueGreenM30Length - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayRF.At(continueGreenM30Length - 1)).Total();
      }
   }

   if(continueGreenM30Length <= _arrayXGB.Total())
   {
      if((CArrayObj*)_arrayXGB.At(continueGreenM30Length - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(continueGreenM30Length - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayXGB.At(continueGreenM30Length - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayXGB.At(continueGreenM30Length - 1)).Total();
      }
   }


   bool result = false;
   if(numberModels > 0)
   {
      if((numberModelsBiggerTreshold / numberModels * 100) >= percentModels)
      {
         result = true;
      }
   }

   return result;
}


bool CSignalGreenM30::CheckModels(string direct)
{
   int continueGreenM30Length = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
      continueGreenM30Length = continueGreenM30.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
      continueGreenM30Length = continueGreenM30.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenM30Length < 1)
      return false;

   double value = 0;
   double sumGbm = 0;
   double aversumGbm = 0;
   int numberModelsGBM = 0;
   if(continueGreenM30Length <= _arrayGBM.Total())
   {
      numberModelsGBM = ((CArrayObj*)_arrayGBM.At(continueGreenM30Length - 1)).Total();
      for(int i = 0; i < numberModelsGBM; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(continueGreenM30Length - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumGbm += value;
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / numberModelsGBM;
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   int numberModelsRF = 0;
   if(continueGreenM30Length <= _arrayRF.Total())
   {
      numberModelsRF = ((CArrayObj*)_arrayRF.At(continueGreenM30Length - 1)).Total();
      for(int i = 0; i < numberModelsRF; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayRF.At(continueGreenM30Length - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumRf += value;
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / numberModelsRF;
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   int numberModelsXGB = 0;
   if(continueGreenM30Length <= _arrayXGB.Total())
   {
      numberModelsXGB = ((CArrayObj*)_arrayXGB.At(continueGreenM30Length - 1)).Total();
      for(int i = 0; i < numberModelsXGB; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(continueGreenM30Length - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumXgb += value;
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / numberModelsXGB;
      }
   }


   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,continueGreenM30Length);
      _arrLongPredRF.Add(averSumRf,continueGreenM30Length);
      _arrLongPredXGB.Add(averSumXgb,continueGreenM30Length);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,continueGreenM30Length);
      _arrShortPredRF.Add(averSumRf,continueGreenM30Length);
      _arrShortPredXGB.Add(averSumXgb,continueGreenM30Length);
   }

   int existModelsGBM = (aversumGbm > 0 ? 1 : 0);
   int existModelsRF = (averSumRf > 0 ? 1 : 0);
   int existModelsXGB = (averSumXgb > 0 ? 1 : 0);

   if(existModelsGBM + existModelsRF + existModelsXGB <= 0)
   {
      return false;
   }

   bool result4 = false;
   bool result1 = false;
   bool result2 = false;
   bool result3 = false;

   //Aver 1 bars
   result1 = GetAverPredPrevBar(direct,continueGreenM30Length,1,1) > InpTreshold1;
   
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,continueGreenM30Length,2,4) > InpTreshold2;
   
   //Aver 5 bars
   result3 = GetAverPredPrevBar(direct,continueGreenM30Length,3,6) > InpTreshold3;

   result4 = CheckAllModelsTreshold(InpTreshold4, InpTreshold5);

   return result4 || result1 || result2 || result3;
}

double CSignalGreenM30::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalGreenM30::CheckFType2(string direct, bool isS1 = false)
{
   int continueGreenM30Length = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
      continueGreenM30Length = continueGreenM30.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;
      continueGreenM30Length = continueGreenM30.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenM30Length < 1)
      return false;

   bool result = false;
   if(isS1)
   {
      if(direct == "Long")
      {
         result = _FArtS1.CArrFilter::CheckLongType2(continueGreenM30Length);
      }
      if(direct == "Short")
      {
         result = _FArtS1.CArrFilter::CheckShortType2(continueGreenM30Length);
      }

   } else {
      if(direct == "Long")
      {
         result = _FArt.CArrFilter::CheckLongType2(continueGreenM30Length);
      }
      if(direct == "Short")
      {
         result = _FArt.CArrFilter::CheckShortType2(continueGreenM30Length);
      }
   }

   return result;
}


CArea* CSignalGreenM30::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;

   if(continueGreenM30 == NULL || !continueGreenM30.Into())
      return NULL;

   return continueGreenM30;
}


CArea* CSignalGreenM30::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *GreenM30 = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreenM30 = (GreenM30 != NULL) ? GreenM30.GetContinue() : NULL;

   if(continueGreenM30 == NULL || !continueGreenM30.Into())
      return NULL;

   return continueGreenM30;
}

#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertGreenM1.mqh"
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

class CSignalGreenM1 : public CSignal
{
   public: CSignalGreenM1(CConfig* paramExpert);
   public: ~CSignalGreenM1(){};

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


void CSignalGreenM1::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelGreenM1_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelGreenM1_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelGreenM1_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelGreenM1_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelGreenM1_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelGreenM1_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelGreenM1_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelGreenM1_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelGreenM1_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelGreenM1_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelGreenM1_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelGreenM1_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


void CSignalGreenM1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CGreenM1GBPUSD_Filters();
      _FArt = new CGreenM1GBPUSD_FiltersType2();
      _FArtS1 = new CGreenM1GBPUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CGreenM1USDJPY_Filters();
      _FArt = new CGreenM1USDJPY_FiltersType2();
      _FArtS1 = new CGreenM1USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CGreenM1EURUSD_Filters();
      _FArt = new CGreenM1EURUSD_FiltersType2();
      _FArtS1 = new CGreenM1EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CGreenM1EURGBP_Filters();
      _FArt = new CGreenM1EURGBP_FiltersType2();
      _FArtS1 = new CGreenM1EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CGreenM1BTCUSD_Filters();
      _FArt = new CGreenM1BTCUSD_FiltersType2();
      _FArtS1 = new CGreenM1BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CGreenM1AUDUSD_Filters();
      _FArt = new CGreenM1AUDUSD_FiltersType2();
      _FArtS1 = new CGreenM1AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CGreenM1ETHUSD_Filters();
      _FArt = new CGreenM1ETHUSD_FiltersType2();
      _FArtS1 = new CGreenM1ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CGreenM1EURCHF_Filters();
      _FArt = new CGreenM1EURCHF_FiltersType2();
      _FArtS1 = new CGreenM1EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CGreenM1GOLD_Filters();
      _FArt = new CGreenM1GOLD_FiltersType2();
      _FArtS1 = new CGreenM1GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CGreenM1NIKK225_Filters();
      _FArt = new CGreenM1NIKK225_FiltersType2();
      _FArtS1 = new CGreenM1NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CGreenM1NQ100_Filters();
      _FArt = new CGreenM1NQ100_FiltersType2();
      _FArtS1 = new CGreenM1NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CGreenM1NZDUSD_Filters();
      _FArt = new CGreenM1NZDUSD_FiltersType2();
      _FArtS1 = new CGreenM1NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CGreenM1SILVER_Filters();
      _FArt = new CGreenM1SILVER_FiltersType2();
      _FArtS1 = new CGreenM1SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CGreenM1SPX500_Filters();
      _FArt = new CGreenM1SPX500_FiltersType2();
      _FArtS1 = new CGreenM1SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CGreenM1USDCAD_Filters();
      _FArt = new CGreenM1USDCAD_FiltersType2();
      _FArtS1 = new CGreenM1USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CGreenM1WTI_Filters();
      _FArt = new CGreenM1WTI_FiltersType2();
      _FArtS1 = new CGreenM1WTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CGreenM1GBPJPY_Filters();
      _FArt = new CGreenM1GBPJPY_FiltersType2();
      _FArtS1 = new CGreenM1GBPJPY_FiltersS1Type2();
      return;
   }
}


CSignalGreenM1::CSignalGreenM1(CConfig* paramExpert) : CSignal(paramExpert)
{
   CreatNewFields();

   CreatModel();
}


bool CSignalGreenM1::MainEntryConditionsLong()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
   CMagentaBull* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   if(lastMagenta == NULL)
      return  false;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);
   bool isWorkTimeNow = datetimeNow.hour >= 1 && datetimeNow.hour <= 21;

   if(!isWorkTimeNow)
      return false;

   if(!green.isStart || !green.isFinish)
      return false;

   if(wave.TotalGreenDays() >= 3)
      return false;
      
   bool isSpecial = false;
   isSpecial = continueGreen.IsSpecial();

   if(wave.Length() < 15)
      return false;

   if(Bar_M1(1).Close() > bb_120.Upper(1))
      return false;

   if(continueGreen.IsStart() && continueGreen.Length() < 10)
      return true;


   return false;
}


bool CSignalGreenM1:: MainEntryConditionsShort()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
   CMagentaBear* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   if(lastMagenta == NULL)
      return  false;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);
   bool isWorkTimeNow = datetimeNow.hour >= 2 && datetimeNow.hour <= 21;

   if(!isWorkTimeNow)
      return false;

   if(!green.isStart || !green.isFinish)
      return false;
   
   if(wave.TotalGreenDays() >= 3)
      return false;

   bool isSpecial = false;
   isSpecial = continueGreen.IsSpecial();

   if(wave.Length() < 15)
      return false;


   if(Bar_M1(1).Close() < bb_120.Lower(1))
      return false;

   if(continueGreen.IsStart() && continueGreen.Length() < 10)
      return true;


   return false;
}


bool CSignalGreenM1::CheckModelsTreshold(string direct, double treshold, double percentModels)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenLength < 1)
      return false;

   double value = 0;
   int numberModels = 0;
   int numberModelsBiggerTreshold = 0;
   if(continueGreenLength <= _arrayGBM.Total())
   {
      if((CArrayObj*)_arrayGBM.At(continueGreenLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).Total();
      }
   }

   if(continueGreenLength <= _arrayRF.Total())
   {
      if((CArrayObj*)_arrayRF.At(continueGreenLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).Total();
      }
   }

   if(continueGreenLength <= _arrayXGB.Total())
   {
      if((CArrayObj*)_arrayXGB.At(continueGreenLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).Total();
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


bool CSignalGreenM1::CheckModels(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenLength < 1)
      return false;

   double value = 0;
   double sumGbm = 0;
   double aversumGbm = 0;
   int numberModelsGBM = 0;
   if(continueGreenLength <= _arrayGBM.Total())
   {
      numberModelsGBM = ((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).Total();
      for(int i = 0; i < numberModelsGBM; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).At(i)).PredictNorm(_F);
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
   if(continueGreenLength <= _arrayRF.Total())
   {
      numberModelsRF = ((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).Total();
      for(int i = 0; i < numberModelsRF; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).At(i)).PredictNorm(_F);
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
   if(continueGreenLength <= _arrayXGB.Total())
   {
      numberModelsXGB = ((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).Total();
      for(int i = 0; i < numberModelsXGB; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).At(i)).PredictNorm(_F);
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
      _arrLongPredGBM.Add(aversumGbm,continueGreenLength);
      _arrLongPredRF.Add(averSumRf,continueGreenLength);
      _arrLongPredXGB.Add(averSumXgb,continueGreenLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,continueGreenLength);
      _arrShortPredRF.Add(averSumRf,continueGreenLength);
      _arrShortPredXGB.Add(averSumXgb,continueGreenLength);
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
   result1 = GetAverPredPrevBar(direct,continueGreenLength,1,1) > InpTreshold1;
   
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,continueGreenLength,2,4) > InpTreshold2;
   
   //Aver 5 bars
   result3 = GetAverPredPrevBar(direct,continueGreenLength,3,6) > InpTreshold3;

   return result4 || result1 || result2 || result3;
}

double CSignalGreenM1::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalGreenM1::CheckFType2(string direct, bool isS1 = false)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else
   {
      return false;
   }

   if(continueGreenLength < 1)
      return false;

   bool result = false;
   if(isS1)
   {
      if(direct == "Long")
      {
         result = _FArtS1.CArrFilter::CheckLongType2(continueGreenLength);
      }
      if(direct == "Short")
      {
         result = _FArtS1.CArrFilter::CheckShortType2(continueGreenLength);
      }

   } else {
      if(direct == "Long")
      {
         result = _FArt.CArrFilter::CheckLongType2(continueGreenLength);
      }
      if(direct == "Short")
      {
         result = _FArt.CArrFilter::CheckShortType2(continueGreenLength);
      }
   }

   return result;
}


CArea* CSignalGreenM1::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}


CArea* CSignalGreenM1::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}

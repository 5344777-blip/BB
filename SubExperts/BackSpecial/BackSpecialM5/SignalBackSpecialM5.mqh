#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBackSpecialM5.mqh"

#include "Filters\BackSpecialM5BaseFiltersAll.mqh"
#include "Filters\BackSpecialM5BaseFiltersML.mqh"


class CSignalBackSpecialM5 : public CSignal
{
   public:CSignalBackSpecialM5(CConfig* paramExpert);
   public:~CSignalBackSpecialM5(void){};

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


void CSignalBackSpecialM5::CreatNewFields()
{
   _F_All = new CBackSpecialM5BaseFiltersAll();
   _F_ML = new CBackSpecialM5BaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CBackSpecialM5GBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CBackSpecialM5USDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CBackSpecialM5EURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CBackSpecialM5EURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CBackSpecialM5BTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CBackSpecialM5AUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CBackSpecialM5ETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CBackSpecialM5EURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CBackSpecialM5DAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CBackSpecialM5GOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CBackSpecialM5NIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CBackSpecialM5NQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CBackSpecialM5NZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CBackSpecialM5SILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CBackSpecialM5SPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CBackSpecialM5TESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CBackSpecialM5USDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CBackSpecialM5WTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CBackSpecialM5GBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


void CSignalBackSpecialM5::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBackSpecialM5_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBackSpecialM5_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBackSpecialM5_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBackSpecialM5_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBackSpecialM5_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBackSpecialM5_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelBackSpecialM5_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBackSpecialM5_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBackSpecialM5_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBackSpecialM5_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBackSpecialM5_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBackSpecialM5_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalBackSpecialM5::CSignalBackSpecialM5(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalBackSpecialM5::MainEntryConditionsLong()
{
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = green.GetContinue();

   CMagentaBull* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isSpecial = false;
   isSpecial = continueGreen.IsSpecial();

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   if(wave.TotalGreenDays() < 1)
      return false;

   if(continueGreen.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   if(!green.isFinish || !isSpecial || !(lastMagenta.Start() < green.dtStartGreenDay))
      return false;

   if(Bar(1).Close() - green.Low() > PointATR(200))
      return false;

   if(Bar(1).Close() > bb_120_M5.Middle(1) - PointATR(100))
      return false;

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
   {
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   }
   else
   {
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;
   }

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   if(isWorkTimeNow && continueGreen.Length() >= 10 && wave.IndexLow() <= 4)
   {
      if(Bar(1).IsBull())
         return true;
   }


   return false;
}


bool CSignalBackSpecialM5:: MainEntryConditionsShort()
{
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = green.GetContinue();

   CMagentaBear* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isSpecial = false;
   isSpecial = continueGreen.IsSpecial();

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   if(wave.TotalGreenDays() < 1)
      return false;

   if(continueGreen.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   if(!green.isFinish || !isSpecial || !(lastMagenta.Start() < green.dtStartGreenDay))
      return false;

   if(green.High() - Bar(1).Close() > PointATR(200))
      return false;

   if(Bar(1).Close() < bb_120_M5.Middle(1) + PointATR(100))
      return false;

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
   {
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   }
   else
   {
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;
   }

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   if(isWorkTimeNow && continueGreen.Length() >= 10 && wave.IndexHigh() <= 4)
   {
      if(Bar(1).IsBear())
         return true;
   }


   return false;
}


bool CSignalBackSpecialM5::CheckModels(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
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
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(continueGreenLength - 1)).At(i)).PredictNorm(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayRF.At(continueGreenLength - 1)).At(i)).PredictNorm(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(continueGreenLength - 1)).At(i)).PredictNorm(_F_ML);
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

   result4 = CheckAllModelsTreshold(InpTreshold4, InpTreshold5);

   return result4 || result1 || result2 || result3;
}

double CSignalBackSpecialM5::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalBackSpecialM5::Check(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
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

   bool result = false;
   if(direct == "Long")
   {
      result = _F_Super.CArrFilter::CheckLong(continueGreenLength);
   }
   if(direct == "Short")
   {
      result = _F_Super.CArrFilter::CheckShort(continueGreenLength);
   }


   return result;
}


CArea* CSignalBackSpecialM5::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}


CArea* CSignalBackSpecialM5::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}

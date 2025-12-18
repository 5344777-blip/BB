#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertGreenM5.mqh"

#include "Filters\GreenM5BaseFiltersAll.mqh"
#include "Filters\GreenM5BaseFiltersML.mqh"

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

class CSignalGreenM5 : public CSignal
{
   public: CSignalGreenM5(CConfig* paramExpert);
   public: ~CSignalGreenM5(){};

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


void CSignalGreenM5::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelGreenM5_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelGreenM5_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelGreenM5_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelGreenM5_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelGreenM5_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelGreenM5_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelGreenM5_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelGreenM5_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelGreenM5_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelGreenM5_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelGreenM5_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelGreenM5_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


void CSignalGreenM5::CreatNewFields()
{
   _F_All = new CGreenM5BaseFiltersAll();
   _F_ML = new CGreenM5BaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CGreenM5GBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CGreenM5USDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CGreenM5EURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CGreenM5EURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CGreenM5BTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CGreenM5AUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CGreenM5ETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CGreenM5EURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CGreenM5DAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CGreenM5GOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CGreenM5NIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CGreenM5NQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CGreenM5NZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CGreenM5SILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CGreenM5SPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CGreenM5TESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CGreenM5USDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CGreenM5WTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CGreenM5GBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


CSignalGreenM5::CSignalGreenM5(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalGreenM5::MainEntryConditionsLong()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
   CMagentaBull* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(!green.isStart || !green.isFinish)
      return false;

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   else
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   if(continueGreen.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }
   
   if(!isWorkTimeNow)
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Weekend && ((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 18) || datetimeNow.day_of_week == 6))
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Summer && (datetimeNow.mon >= 7 && datetimeNow.mon <= 8))
      return false;

   if(Bars(_Symbol,PERIOD_M5,green.dtPenetraition,green.dtStopGreenDay) <= _paramExpert.GetSetParam().MinGreenLength)
      return false;

   if(Bar_M5(1).Close() - Bar_M5(1).Open() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;

   if(bb_120.Upper(1) - Bar_M5(1).Close() < PointATR(_paramExpert.GetSetParam().BorderFromBB_Green))
      return false;

   if(green.High() - Bar_M5(1).Close() < PointATR(_paramExpert.GetSetParam().BorderFromGreen))
      return false;

   if(lastMagenta != NULL && lastMagenta.GetNumbersBeginningGreenDay() >= _paramExpert.GetSetParam().MagentaGreenDays)
      return false;

   if(wave.TotalGreenDays() >= _paramExpert.GetSetParam().TotalGreenDays)
      return false;

   if((iClose(_Symbol,PERIOD_M5,green.IndexHigh()) - Bar_M5(1).Close()) / (iClose(_Symbol,PERIOD_M5,green.IndexHigh()) - bb_120.Upper(Bars(_Symbol,PERIOD_M5,green.dtPenetraition,TimeCurrent()))) 
   < _paramExpert.GetSetParam().Fibo)
      if(green.H1() > PointATR(600))
         return false;

//// Signal

   if(continueGreen.Length() > 15)
      return false;

   if(wave.TotalGreenDays() <= 1 && green.H1() / green.H2() > _paramExpert.GetSetParam().greenH1H2_size1 && green.H1() > PointATR(_paramExpert.GetSetParam().greenH1_size1))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT)) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && continueGreen.Length() == InpNumberBarPrint))
         return true;
   }

   if(wave.TotalGreenDays() > 1 && green.H1() / green.H2() > _paramExpert.GetSetParam().greenH1H2_size2 && green.H1() > PointATR(_paramExpert.GetSetParam().greenH1_size2))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT)) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && continueGreen.Length() == InpNumberBarPrint))
         return true;
   }


   return false;
}


bool CSignalGreenM5:: MainEntryConditionsShort()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
   CMagentaBear* lastMagenta = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
   
   if(!green.isStart || !green.isFinish)
      return false;

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   else
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   if(continueGreen.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   if(!isWorkTimeNow)
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Weekend && ((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 18) || datetimeNow.day_of_week == 6))
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Summer && (datetimeNow.mon >= 7 && datetimeNow.mon <= 8))
      return false;

   if(Bars(_Symbol,PERIOD_M5,green.dtPenetraition,green.dtStopGreenDay) <= _paramExpert.GetSetParam().MinGreenLength)
      return false;

   if(Bar_M5(1).Open() - Bar_M5(1).Close() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;

   if(Bar_M5(1).Close() - bb_120.Lower(1) < PointATR(_paramExpert.GetSetParam().BorderFromBB_Green))
      return false;

   if(Bar_M5(1).Close() - green.Low() < PointATR(_paramExpert.GetSetParam().BorderFromGreen))
      return false;

   if(lastMagenta != NULL && lastMagenta.GetNumbersBeginningGreenDay() >= _paramExpert.GetSetParam().MagentaGreenDays)
      return false;

   if(wave.TotalGreenDays() >= _paramExpert.GetSetParam().TotalGreenDays)
      return false;

   if((Bar_M5(1).Close() - iClose(_Symbol,PERIOD_M5,green.IndexLow())) / (bb_120.Lower(Bars(_Symbol,PERIOD_M5,green.dtPenetraition,TimeCurrent())) - iClose(_Symbol,PERIOD_M5,green.IndexLow())) 
   < _paramExpert.GetSetParam().Fibo)
      if(green.H1() > PointATR(600))
         return false;

   if(continueGreen.Length() > 15)
      return false;
   
   int ggg = wave.TotalGreenDays() ;
   
   if(wave.TotalGreenDays() <= 1 && green.H1() / green.H2() > _paramExpert.GetSetParam().greenH1H2_size1 && green.H1() > PointATR(_paramExpert.GetSetParam().greenH1_size1))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT)) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && continueGreen.Length() == InpNumberBarPrint))
         return true;
   }

   if(wave.TotalGreenDays() > 1 && green.H1() / green.H2() > _paramExpert.GetSetParam().greenH1H2_size2 && green.H1() > PointATR(_paramExpert.GetSetParam().greenH1_size2))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT)) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && continueGreen.Length() == InpNumberBarPrint))
         return true;
   }


   return false;
}


bool CSignalGreenM5::CheckModels(string direct)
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

   return true;
   return true;
   return true;
   
   if(existModelsGBM + existModelsRF + existModelsXGB <= 0)
   {
      return false;
   }



   bool result1 = false;
   bool result2 = false;
   bool result3 = false;

   //Aver 1 bars
   result1 = GetAverPredPrevBar(direct,continueGreenLength,1,1) > InpTreshold1;
   
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,continueGreenLength,2,4) > InpTreshold2;
   
   //Aver 5 bars
   result3 = GetAverPredPrevBar(direct,continueGreenLength,3,6) > InpTreshold3;


   return result1 || result2 || result3;
}

double CSignalGreenM5::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalGreenM5::Check(string direct)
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

   if(continueGreenLength < 1)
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


CArea* CSignalGreenM5::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}


CArea* CSignalGreenM5::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}

#include <Expert\ExpertSignal.mqh>
#include "SubExpertMA240M5.mqh"
#include "..\..\..\Signal\Signal.mqh"
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Helpers\HelperInd.mqh"

#include "Filters\MA240M5BaseFiltersAll.mqh"
#include "Filters\MA240M5BaseFiltersML.mqh"

//#include "Models\EURUSD\ModelsEURUSD.mqh"
//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\DAX\ModelsDAX.mqh"
//#include "Models\GOLD\ModelsGOLD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"
//#include "Models\AUDUSD\ModelsAUDUSD.mqh"
//#include "Models\GBPJPY\ModelsGBPJPY.mqh"
//#include "Models\USDCAD\ModelsUSDCAD.mqh"
//#include "Models\EURGBP\ModelsEURGBP.mqh"
//#include "Models\NZDUSD\ModelsNZDUSD.mqh"
//#include "Models\EURCHF\ModelsEURCHF.mqh"

class CSignalMA240M5 : public CSignal
{
   public: CSignalMA240M5(CConfig* paramExpert);
   public: ~CSignalMA240M5(void){};

   private: bool MainEntryConditionsLong();
   private: bool MainEntryConditionsShort();

   private: virtual void CreatNewFields();
   private: virtual void CreatModel();
   public: virtual bool CheckModels(string direct);
   public: virtual bool Check(string direct);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);

   protected: virtual CAreaWave* GetAreaOpenDealLong();
   protected: virtual CAreaWave* GetAreaOpenDealShort();
};


void CSignalMA240M5::CreatNewFields()
{
   _F_All = new CMA240M5BaseFiltersAll();
   _F_ML = new CMA240M5BaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CMA240M5GBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CMA240M5USDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CMA240M5EURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CMA240M5EURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CMA240M5BTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CMA240M5AUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CMA240M5ETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CMA240M5EURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CMA240M5DAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CMA240M5GOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CMA240M5NIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CMA240M5NQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CMA240M5NZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CMA240M5SILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CMA240M5SPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CMA240M5TESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CMA240M5USDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CMA240M5WTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CMA240M5GBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


void CSignalMA240M5::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelMA240M5_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelMA240M5_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelMA240M5_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelMA240M5_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelMA240M5_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelMA240M5_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelMA240M5_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelMA240M5_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelMA240M5_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelMA240M5_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelMA240M5_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelMA240M5_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalMA240M5::CSignalMA240M5(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalMA240M5::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CArrayMABull *arrayGold = wave.GetArrayGold();
   CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB *bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M5();

   MqlDateTime datetimeNow;
   TimeToStruct (TimeCurrent(),datetimeNow);

   double totalGoldSpecial = 0;
   for(int i=0; i <= arrayGold.Total() - 1;i++)
   {
      if(arrayGold.At(i).IsSpecial())
         totalGoldSpecial = totalGoldSpecial + 1;
   }

   if(arrayGold.Total() < 1 || gold.IsSpecial() || !gold.Into())
      return false;

   if(arrayAqua.Total() > 0 && aqua.Into() && !aqua.IsSpecial())
      return false;

   if(totalGoldSpecial >= 2)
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

   if(gold.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   bool touch34BB = false;
   for(int i = 1; i < gold.Length(); i++)
   {
      if(Bar_M5(i).High() > bb_120.Middle(i) + 0.24 * bb_120.Delta(i))
         touch34BB = true;
   }

   if(isWorkTimeNow && Bar_M5(1).Close() - Bar_M5(1).Open() > PointATR(_paramExpert.GetSetParam().BarSize) && !touch34BB && Bar_M5(1).Close() < MA_240.MA(1) + 0.2 * bb_120.Delta(1) && Bar_M5(1).Close() > MA_240.MA(1))
   {
      if(((_F_ML._mode != _PRINT) && gold.Length() <= 15) || ((_F_ML._mode == _PRINT) && (gold.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA240M5:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CArrayMABear *arrayGold = wave.GetArrayGold();
   CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   double totalGoldSpecial = 0;
   for(int i=0; i <= arrayGold.Total() - 1;i++)
   {
      if(arrayGold.At(i).IsSpecial())
         totalGoldSpecial = totalGoldSpecial + 1;
   }

   if(totalGoldSpecial >= 2)
      return false;

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB *bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M5();

   if(arrayGold.Total() < 1 || gold.IsSpecial() || !gold.Into())
      return false;

   if(arrayAqua.Total() > 0 && aqua.Into() && !aqua.IsSpecial())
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
      
   if(gold.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   bool touch34BB = false;
   for(int i = 1; i < gold.Length(); i++)
   {
      if(Bar_M5(i).Low() < bb_120.Middle(i) - 0.24 * bb_120.Delta(i))
         touch34BB = true;
   }

   if(isWorkTimeNow && Bar_M5(1).Open() - Bar_M5(1).Close() > PointATR(_paramExpert.GetSetParam().BarSize) && !touch34BB && Bar_M5(1).Close() > MA_240.MA(1) - 0.2 * bb_120.Delta(1) && Bar_M5(1).Close() < MA_240.MA(1))
   {
      if(((_F_ML._mode != _PRINT) && gold.Length() <= 15) || ((_F_ML._mode == _PRINT) && (gold.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA240M5::CheckModels(string direct)
{
   int goldLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

      CArrayMABull *arrayGold = wave.GetArrayGold();
      CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABear *arrayGold = wave.GetArrayGold();
      CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else
   {
      return false;
   }

   if(goldLength < 1)
      return false;

   double value = 0;
   double sumGbm = 0;
   double aversumGbm = 0;
   if(goldLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(goldLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(goldLength - 1)).At(i)).PredictNorm(_F_ML);
         AddValuePredictAllModels(value);
         sumGbm += value;
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / ((CArrayObj*)_arrayGBM.At(goldLength - 1)).Total();
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   if(goldLength <= _arrayRF.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayRF.At(goldLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayRF.At(goldLength - 1)).At(i)).PredictNorm(_F_ML);
         AddValuePredictAllModels(value);
         sumRf += value;
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / ((CArrayObj*)_arrayRF.At(goldLength - 1)).Total();
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   if(goldLength <= _arrayXGB.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(goldLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(goldLength - 1)).At(i)).PredictNorm(_F_ML);
         AddValuePredictAllModels(value);
         sumXgb += value;
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(goldLength - 1)).Total();
      }
   }

   bool isLengthAverPredBiggerOneBar = false;
   double avAvSumGBM = 0;
   double avAvSumRF = 0;
   double avAvSumXGB = 0;

   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,goldLength);
      _arrLongPredRF.Add(averSumRf,goldLength);
      _arrLongPredXGB.Add(averSumXgb,goldLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,goldLength);
      _arrShortPredRF.Add(averSumRf,goldLength);
      _arrShortPredXGB.Add(averSumXgb,goldLength);

      avAvSumGBM = _arrShortPredGBM.GetAverPred(goldLength);
      avAvSumRF = _arrShortPredRF.GetAverPred(goldLength);
      avAvSumXGB = _arrShortPredXGB.GetAverPred(goldLength);

      if((_arrShortPredGBM.GetLengthAverPred() > 1) || (_arrShortPredRF.GetLengthAverPred() > 1) || (_arrShortPredXGB.GetLengthAverPred() > 1))
         isLengthAverPredBiggerOneBar = true;

   }

   int existModelsGBM = (aversumGbm > 0 ? 1 : 0);
   int existModelsRF = (averSumRf > 0 ? 1 : 0);
   int existModelsXGB = (averSumXgb > 0 ? 1 : 0);

   if(existModelsGBM + existModelsRF + existModelsXGB <= 0)
   {
      return false;
   }

   bool result4 = false;
   bool result0 = false;
   bool result1 = false;
   bool result2 = false;
   bool result3 = false;

   //Aver 1 bars
   if(goldLength <= 2)
      result0 = GetAverPredPrevBar(direct,goldLength,1,1) > InpTreshold0;

   result1 = GetAverPredPrevBar(direct,goldLength,1,1) > InpTreshold1;

   //Aver 2 bars
   result2 = GetAverPredPrevBar(direct,goldLength,4,2) > InpTreshold2;

   //Aver 3 bars
   result3 = GetAverPredPrevBar(direct,goldLength,6,3) > InpTreshold3;

   result4 = CheckAllModelsTreshold(InpTreshold4, InpTreshold5);

   return result4 || result0 || result1 || result2 || result3;

}

double CSignalMA240M5::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalMA240M5::Check(string direct)
{
   int goldLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayGold = wave.GetArrayGold();
      CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABear *arrayGold = wave.GetArrayGold();
      CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else
   {
      return false;
   }

   if(goldLength < 1)
      return false;

   bool result = false;
   if(direct == "Long")
   {
      result = _F_Super.CArrFilter::CheckLong(goldLength);
   }
   if(direct == "Short")
   {
      result = _F_Super.CArrFilter::CheckShort(goldLength);
   }


   return result;
}


CAreaWave* CSignalMA240M5::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayGold = wave.GetArrayGold();
   CAquaBull* gold = arrayGold.At(arrayGold.Total() - 1);

   if(gold == NULL || !gold.Into())
      return NULL;

   return gold;
}


CAreaWave* CSignalMA240M5::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayGold = wave.GetArrayGold();
   CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

   if(gold == NULL || !gold.Into())
      return NULL;

   return gold;
}

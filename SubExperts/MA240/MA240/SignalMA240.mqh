#include <Expert\ExpertSignal.mqh>
#include "SubExpertMA240.mqh"
#include "..\..\..\Signal\Signal.mqh"
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Helpers\HelperInd.mqh"

#include "Filters\MA240BaseFiltersAll.mqh"
#include "Filters\MA240BaseFiltersML.mqh"

//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\AUDUSD\ModelsAUDUSD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"
//#include "Models\EURUSD\ModelsEURUSD.mqh"
//#include "Models\GBPJPY\ModelsGBPJPY.mqh"


class CSignalMA240 : public CSignal
{
   public: CSignalMA240(CConfig* paramExpert);
   public: ~CSignalMA240(void){};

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


void CSignalMA240::CreatNewFields()
{
   _F_All = new CMA240BaseFiltersAll();
   _F_ML = new CMA240BaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CMA240GBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CMA240USDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CMA240EURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CMA240EURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CMA240BTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CMA240AUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CMA240ETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CMA240EURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CMA240DAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CMA240GOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CMA240NIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CMA240NQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CMA240NZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CMA240SILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CMA240SPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CMA240TESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CMA240USDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CMA240WTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CMA240GBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


void CSignalMA240::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelMA240_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelMA240_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelMA240_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelMA240_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelMA240_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelMA240_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelMA240_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelMA240_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelMA240_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelMA240_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelMA240_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelMA240_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalMA240::CSignalMA240(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalMA240::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CArrayMABull *arrayGold = wave.GetArrayGold();
   CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(arrayGold.Total() < 1 || gold.IsSpecial() || !gold.Into())
      return false;

   if(arrayAqua.Total() > 0 && aqua.Into())
      return false;

   if(gold.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   _levelLong = MA_240.MA(gold.Length());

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

   bool touch34BB = false;
   for(int i = 1; i < gold.Length(); i++)
   {
      if(Bar(i).High() > bb_120.Middle(i) + 0.24 * bb_120.Delta(i))
         touch34BB = true;
   }

   if(isWorkTimeNow && Bar(1).Close() - Bar(1).Open() > PointATR(_paramExpert.GetSetParam().BarSize) && !touch34BB && Bar(1).Close() < MA_240.MA(1) + 0.25 * bb_120.Delta(gold.Length()) && Bar(1).Close() > MA_240.MA(1))
   {
      if(((_F_ML._mode != _PRINT) && gold.Length() <= 20) || ((_F_ML._mode == _PRINT) && (gold.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA240:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CArrayMABear *arrayGold = wave.GetArrayGold();
   CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M15();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(arrayGold.Total() < 1 || gold.IsSpecial() || !gold.Into())
      return false;

   if(arrayAqua.Total() > 0 && aqua.Into())
      return false;

   if(gold.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   _levelShort = MA_240.MA(gold.Length());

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

   bool touch34BB = false;
   for(int i = 1; i < gold.Length(); i++)
   {
      if(Bar(i).Low() < bb_120.Middle(i) - 0.24 * bb_120.Delta(i))
         touch34BB = true;
   }

   if(isWorkTimeNow && Bar(1).Open() - Bar(1).Close() > PointATR(_paramExpert.GetSetParam().BarSize) && !touch34BB && Bar(1).Close() > MA_240.MA(1) - 0.25 * bb_120.Delta(gold.Length()) && Bar(1).Close() < MA_240.MA(1))
   {
      if(((_F_ML._mode != _PRINT) && gold.Length() <= 20) || ((_F_ML._mode == _PRINT) && (gold.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA240::CheckModels(string direct)
{
   int goldLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

      CArrayMABull *arrayGold = wave.GetArrayGold();
      CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABear *arrayGold = wave.GetArrayGold();
      CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else
   {
      return false;
   }

   if (goldLength < 1)
      return false;

   double value = 0;
   double sumGbm = 0;
   double aversumGbm = 0;
   if(goldLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(goldLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(goldLength - 1)).At(i)).Predict(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayRF.At(goldLength - 1)).At(i)).Predict(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(goldLength - 1)).At(i)).Predict(_F_ML);
         AddValuePredictAllModels(value);
         sumXgb += value;
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(goldLength - 1)).Total();
      }
   }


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
   }

   int existModelsGBM = (aversumGbm > 0 ? 1 : 0);
   int existModelsRF = (averSumRf > 0 ? 1 : 0);
   int existModelsXGB = (averSumXgb > 0 ? 1 : 0);
   
   ///!!!
   return true;
   return true;
   return true;
   
   if(existModelsGBM + existModelsRF + existModelsXGB <= 0)
   {
      return false;
   }

   bool result = false;
   bool result1 = false;
   bool result2 = false;
   bool result3 = false;

   //Aver 2 bars
   result1 = GetAverPredPrevBar(direct,goldLength,4,2) > InpTreshold1;
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,goldLength,6,3) > InpTreshold2;
   //Aver 5 bars
   result3 = GetAverPredPrevBar(direct,goldLength,10,5) > InpTreshold3;


   result = result1 || result2 || result3;
   return result;

}


double CSignalMA240::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM - 0.25) * (avAvSumGBM > 0 ? 1 : 0) / 0.5  + (avAvSumRF - 0.15) * (avAvSumRF > 0 ? 1 : 0) / 0.7 + (avAvSumXGB - 0.35) * (avAvSumXGB > 0 ? 1 : 0) / 0.30) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalMA240::Check(string direct)
{
   int goldLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

      CArrayMABull *arrayGold = wave.GetArrayGold();
      CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABear *arrayGold = wave.GetArrayGold();
      CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else
   {
      return false;
   }

   if (goldLength < 1)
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


CArea* CSignalMA240::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayGold = wave.GetArrayGold();
   CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

   if(arrayGold.Total() < 1 || !gold.Into() || gold == NULL)
      return NULL;

   return gold;
}


CArea* CSignalMA240::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayGold = wave.GetArrayGold();
   CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

   if(arrayGold.Total() < 1 || !gold.Into() || gold == NULL)
      return NULL;

   return gold;
}

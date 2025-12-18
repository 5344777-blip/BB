#include <Expert\ExpertSignal.mqh>
#include "SubExpertMA240M1.mqh"
#include "..\..\..\Signal\Signal.mqh"
#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Helpers\HelperInd.mqh"
#include "Filters\MA240M1BaseFilters.mqh"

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

class CSignalMA240M1 : public CSignal
{
   public: CSignalMA240M1(CConfig* paramExpert);
   public: ~CSignalMA240M1(void){};

   private: bool MainEntryConditionsShort();
   private: bool MainEntryConditionsLong();
   private: virtual void CreatNewFields();
   private: virtual void CreatModel();
   public: virtual bool CheckModels(string direct);
   public: virtual bool CheckModelsTreshold(string direct, double treshold, double percentModels);
   public: virtual bool CheckFType2(string direct, bool isS1 = false);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);

   protected: virtual CAreaWave* GetAreaOpenDealLong();
   protected: virtual CAreaWave* GetAreaOpenDealShort();
};


void CSignalMA240M1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CMA240M1GBPUSD_Filters();
      _FArt = new CMA240M1GBPUSD_FiltersType2();
      _FArtS1 = new CMA240M1GBPUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CMA240M1USDJPY_Filters();
      _FArt = new CMA240M1USDJPY_FiltersType2();
      _FArtS1 = new CMA240M1USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CMA240M1EURUSD_Filters();
      _FArt = new CMA240M1EURUSD_FiltersType2();
      _FArtS1 = new CMA240M1EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CMA240M1EURGBP_Filters();
      _FArt = new CMA240M1EURGBP_FiltersType2();
      _FArtS1 = new CMA240M1EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CMA240M1BTCUSD_Filters();
      _FArt = new CMA240M1BTCUSD_FiltersType2();
      _FArtS1 = new CMA240M1BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CMA240M1AUDUSD_Filters();
      _FArt = new CMA240M1AUDUSD_FiltersType2();
      _FArtS1 = new CMA240M1AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CMA240M1ETHUSD_Filters();
      _FArt = new CMA240M1ETHUSD_FiltersType2();
      _FArtS1 = new CMA240M1ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CMA240M1EURCHF_Filters();
      _FArt = new CMA240M1EURCHF_FiltersType2();
      _FArtS1 = new CMA240M1EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CMA240M1DAX_Filters();
      _FArt = new CMA240M1DAX_FiltersType2();
      _FArtS1 = new CMA240M1DAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CMA240M1GOLD_Filters();
      _FArt = new CMA240M1GOLD_FiltersType2();
      _FArtS1 = new CMA240M1GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CMA240M1NIKK225_Filters();
      _FArt = new CMA240M1NIKK225_FiltersType2();
      _FArtS1 = new CMA240M1NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CMA240M1NQ100_Filters();
      _FArt = new CMA240M1NQ100_FiltersType2();
      _FArtS1 = new CMA240M1NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CMA240M1NZDUSD_Filters();
      _FArt = new CMA240M1NZDUSD_FiltersType2();
      _FArtS1 = new CMA240M1NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CMA240M1SILVER_Filters();
      _FArt = new CMA240M1SILVER_FiltersType2();
      _FArtS1 = new CMA240M1SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CMA240M1SPX500_Filters();
      _FArt = new CMA240M1SPX500_FiltersType2();
      _FArtS1 = new CMA240M1SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CMA240M1TESLA_Filters();
      _FArt = new CMA240M1TESLA_FiltersType2();
      _FArtS1 = new CMA240M1TESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CMA240M1USDCAD_Filters();
      _FArt = new CMA240M1USDCAD_FiltersType2();
      _FArtS1 = new CMA240M1USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CMA240M1WTI_Filters();
      _FArt = new CMA240M1WTI_FiltersType2();
      _FArtS1 = new CMA240M1WTI_FiltersS1Type2();
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _F = new CMA240M1GBPJPY_Filters();
      _FArt = new CMA240M1GBPJPY_FiltersType2();
      _FArtS1 = new CMA240M1GBPJPY_FiltersS1Type2();
      return;
   }
}


void CSignalMA240M1::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelMA240M1_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelMA240M1_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelMA240M1_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelMA240M1_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelMA240M1_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelMA240M1_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelMA240M1_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelMA240M1_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelMA240M1_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelMA240M1_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelMA240M1_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelMA240M1_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalMA240M1::CSignalMA240M1(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalMA240M1::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CArrayMABull *arrayGold = wave.GetArrayGold();
   CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M1();
   CCustomBB *bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M1();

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
      if(Bar_M1(i).High() > bb_120.Middle(i) + 0.24 * bb_120.Delta(i))
         touch34BB = true;
   }

   if(isWorkTimeNow && Bar_M1(1).Close() - Bar_M1(1).Open() > PointATR(_paramExpert.GetSetParam().barSize) && !touch34BB && Bar_M1(1).Close() < MA_240.MA(1) + 0.2 * bb_120.Delta(1) && Bar_M1(1).Close() > MA_240.MA(1))
   {
      if(((_F._modeNEW != _PRINT) && gold.Length() <= 15) || ((_F._modeNEW == _PRINT) && (gold.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA240M1:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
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

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M1();
   CCustomBB *bb_120M15 = ExtExpert.GetBB_120_M15();
   CCustomMA* MA_240 = ExtExpert.GetMA_240_M1();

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
      if(Bar_M1(i).Low() < bb_120.Middle(i) - 0.24 * bb_120.Delta(i))
         touch34BB = true;
   }

   if(isWorkTimeNow && Bar_M1(1).Open() - Bar_M1(1).Close() > PointATR(_paramExpert.GetSetParam().barSize) && !touch34BB && Bar_M1(1).Close() > MA_240.MA(1) - 0.2 * bb_120.Delta(1) && Bar_M1(1).Close() < MA_240.MA(1))
   {
      if(((_F._modeNEW != _PRINT) && gold.Length() <= 15) || ((_F._modeNEW == _PRINT) && (gold.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA240M1::CheckModelsTreshold(string direct, double treshold, double percentModels)
{
   int goldLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

      CArrayMABull *arrayGold = wave.GetArrayGold();
      CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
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
   int numberModels = 0;
   int numberModelsBiggerTreshold = 0;
   if(goldLength <= _arrayGBM.Total())
   {
      if((CArrayObj*)_arrayGBM.At(goldLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(goldLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayGBM.At(goldLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayGBM.At(goldLength - 1)).Total();
      }
   }

   if(goldLength <= _arrayRF.Total())
   {
      if((CArrayObj*)_arrayRF.At(goldLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayRF.At(goldLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayRF.At(goldLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayRF.At(goldLength - 1)).Total();
      }
   }

   if(goldLength <= _arrayXGB.Total())
   {
      if((CArrayObj*)_arrayXGB.At(goldLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(goldLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayXGB.At(goldLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayXGB.At(goldLength - 1)).Total();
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


bool CSignalMA240M1::CheckModels(string direct)
{
   int goldLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

      CArrayMABull *arrayGold = wave.GetArrayGold();
      CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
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
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(goldLength - 1)).At(i)).PredictNorm(_F);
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
         value = ((CModel*)((CArrayObj*)_arrayRF.At(goldLength - 1)).At(i)).PredictNorm(_F);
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
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(goldLength - 1)).At(i)).PredictNorm(_F);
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


   return result4 || result0 || result1 || result2 || result3;

}

double CSignalMA240M1::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalMA240M1::CheckFType2(string direct, bool isS1 = false)
{
   int goldLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayGold = wave.GetArrayGold();
      CMABull *gold = arrayGold.At(arrayGold.Total() - 1);

      goldLength = gold.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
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
   if(isS1)
   {
      if(direct == "Long")
      {
         result = _FArtS1.CArrFilter::CheckLongType2(goldLength);
      }
      if(direct == "Short")
      {
         result = _FArtS1.CArrFilter::CheckShortType2(goldLength);
      }

   } else {
      if(direct == "Long")
      {
         result = _FArt.CArrFilter::CheckLongType2(goldLength);
      }
      if(direct == "Short")
      {
         result = _FArt.CArrFilter::CheckShortType2(goldLength);
      }
   }

   return result;
}


CAreaWave* CSignalMA240M1::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayGold = wave.GetArrayGold();
   CAquaBull* gold = arrayGold.At(arrayGold.Total() - 1);

   if(gold == NULL || !gold.Into())
      return NULL;

   return gold;
}


CAreaWave* CSignalMA240M1::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayGold = wave.GetArrayGold();
   CMABear *gold = arrayGold.At(arrayGold.Total() - 1);

   if(gold == NULL || !gold.Into())
      return NULL;

   return gold;
}

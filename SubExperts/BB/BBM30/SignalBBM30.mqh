#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBBM30.mqh"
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


class CSignalBBM30 : public CSignal
{
   public: CSignalBBM30(CConfig* paramExpert);
   public: ~CSignalBBM30(){};

   private: bool MainEntryConditionsLong();
   private: bool MainEntryConditionsShort();
   private: virtual void CreatNewFields();
   private: virtual void CreatModel();
   public: virtual bool CheckModels(string direct);
   public: virtual bool CheckModelsTreshold(string direct, double treshold, double percentModels);
   public: virtual bool CheckFType2(string direct, bool isS1 = false);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);

   protected: virtual CAreaWave* GetAreaOpenDealLong();
   protected: virtual CAreaWave* GetAreaOpenDealShort();
};


void CSignalBBM30::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBBM30_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBBM30_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBBM30_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBBM30_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBBM30_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBBM30_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelBBM30_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBBM30_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBBM30_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBBM30_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBBM30_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBBM30_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


void CSignalBBM30::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CBBM30GBPUSD_Filters();
      _FArt = new CBBM30GBPUSD_FiltersType2();
      _FArtS1 = new CBBM30GBPUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CBBM30USDJPY_Filters();
      _FArt = new CBBM30USDJPY_FiltersType2();
      _FArtS1 = new CBBM30USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CBBM30EURUSD_Filters();
      _FArt = new CBBM30EURUSD_FiltersType2();
      _FArtS1 = new CBBM30EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CBBM30EURGBP_Filters();
      _FArt = new CBBM30EURGBP_FiltersType2();
      _FArtS1 = new CBBM30EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CBBM30BTCUSD_Filters();
      _FArt = new CBBM30BTCUSD_FiltersType2();
      _FArtS1 = new CBBM30BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CBBM30AUDUSD_Filters();
      _FArt = new CBBM30AUDUSD_FiltersType2();
      _FArtS1 = new CBBM30AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CBBM30ETHUSD_Filters();
      _FArt = new CBBM30ETHUSD_FiltersType2();
      _FArtS1 = new CBBM30ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CBBM30EURCHF_Filters();
      _FArt = new CBBM30EURCHF_FiltersType2();
      _FArtS1 = new CBBM30EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CBBM30DAX_Filters();
      _FArt = new CBBM30DAX_FiltersType2();
      _FArtS1 = new CBBM30DAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CBBM30GOLD_Filters();
      _FArt = new CBBM30GOLD_FiltersType2();
      _FArtS1 = new CBBM30GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CBBM30NIKK225_Filters();
      _FArt = new CBBM30NIKK225_FiltersType2();
      _FArtS1 = new CBBM30NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CBBM30NQ100_Filters();
      _FArt = new CBBM30NQ100_FiltersType2();
      _FArtS1 = new CBBM30NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CBBM30NZDUSD_Filters();
      _FArt = new CBBM30NZDUSD_FiltersType2();
      _FArtS1 = new CBBM30NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CBBM30SILVER_Filters();
      _FArt = new CBBM30SILVER_FiltersType2();
      _FArtS1 = new CBBM30SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CBBM30SPX500_Filters();
      _FArt = new CBBM30SPX500_FiltersType2();
      _FArtS1 = new CBBM30SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CBBM30TESLA_Filters();
      _FArt = new CBBM30TESLA_FiltersType2();
      _FArtS1 = new CBBM30TESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CBBM30USDCAD_Filters();
      _FArt = new CBBM30USDCAD_FiltersType2();
      _FArtS1 = new CBBM30USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CBBM30WTI_Filters();
      _FArt = new CBBM30WTI_FiltersType2();
      _FArtS1 = new CBBM30WTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CBBM30GBPJPY_Filters();
      _FArt = new CBBM30GBPJPY_FiltersType2();
      _FArtS1 = new CBBM30GBPJPY_FiltersS1Type2();
      return;
   }
}


CSignalBBM30::CSignalBBM30(CConfig* paramExpert) : CSignal(paramExpert)
{
   CreatNewFields();
   CreatModel();
}


bool CSignalBBM30::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M30();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(aqua == NULL || !aqua.Into())
      return false;

   if(aqua.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   bool touch34BBM30 = false;
   for(int i = 1; i < aqua.Length(); i++)
   {
      if(Bar(i).High() > bb_120.Middle(i) + 0.24 * bb_120.Delta(i))
         touch34BBM30 = true;
   }
 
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

   if(isWorkTimeNow && Bar(1).Close() - Bar(1).Open() > PointATR(_paramExpert.GetSetParam().barSize) && !touch34BBM30 && Bar(1).Close() < bb_120.Lower(1) + 0.2 * bb_120.Delta(1) && Bar(1).Close() > bb_120.Lower(1))
   {
      if(((_F._modeNEW != _PRINT) && aqua.Length() <= 15) || ((_F._modeNEW == _PRINT) && (aqua.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }

   return false;
}


bool CSignalBBM30:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M30();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(aqua == NULL || !aqua.Into())
      return false;

   if(aqua.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }
 
   bool touch34BBM30 = false;
   for(int i = 1; i < aqua.Length(); i++)
   {
      if(Bar(i).Low() < bb_120.Middle(i) - 0.24 * bb_120.Delta(i))
         touch34BBM30 = true;
   }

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

   if(isWorkTimeNow && Bar(1).Open() - Bar(1).Close() > PointATR(_paramExpert.GetSetParam().barSize) && !touch34BBM30 && Bar(1).Close() > bb_120.Upper(1) - 0.2 * bb_120.Delta(1) && Bar(1).Close() < bb_120.Upper(1))
   {
      if(((_F._modeNEW != _PRINT) && aqua.Length() <= 15) || ((_F._modeNEW == _PRINT) && (aqua.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalBBM30::CheckModelsTreshold(string direct, double treshold, double percentModels)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
      CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else
   {
      return false;
   }

   if (aquaLength < 1)
      return false;

   double value = 0;
   int numberModels = 0;
   int numberModelsBiggerTreshold = 0;
   if(aquaLength <= _arrayGBM.Total())
   {
      if((CArrayObj*)_arrayGBM.At(aquaLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(aquaLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayGBM.At(aquaLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayGBM.At(aquaLength - 1)).Total();
      }
   }

   if(aquaLength <= _arrayRF.Total())
   {
      if((CArrayObj*)_arrayRF.At(aquaLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayRF.At(aquaLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayRF.At(aquaLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayRF.At(aquaLength - 1)).Total();
      }
   }

   if(aquaLength <= _arrayXGB.Total())
   {
      if((CArrayObj*)_arrayXGB.At(aquaLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(aquaLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayXGB.At(aquaLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayXGB.At(aquaLength - 1)).Total();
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


bool CSignalBBM30::CheckModels(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
      CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else
   {
      return false;
   }

   if(aquaLength < 1)
      return false;

   double value = 0;
   double sumGbm = 0;
   double aversumGbm = 0;
   int numberModelsGBM = 0;
   if(aquaLength <= _arrayGBM.Total())
   {
      numberModelsGBM = ((CArrayObj*)_arrayGBM.At(aquaLength - 1)).Total();
      for(int i = 0; i < numberModelsGBM; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(aquaLength - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumGbm += value;
      }
      if(MathAbs(sumGbm) > DBL_EPSILON)
      {
         aversumGbm = sumGbm / numberModelsGBM;
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   int numberModelsRF = 0;
   if(aquaLength <= _arrayRF.Total())
   {
      numberModelsRF = ((CArrayObj*)_arrayRF.At(aquaLength - 1)).Total();
      for(int i = 0; i < numberModelsRF; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayRF.At(aquaLength - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumRf += value;
      }
      if(MathAbs(sumRf) > DBL_EPSILON)
      {
         averSumRf = sumRf / numberModelsRF;
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   int numberModelsXGB = 0;
   if(aquaLength <= _arrayXGB.Total())
   {
      numberModelsXGB = ((CArrayObj*)_arrayXGB.At(aquaLength - 1)).Total();
      for(int i = 0; i < numberModelsXGB; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(aquaLength - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumXgb += value;
      }
      if(MathAbs(sumXgb) > DBL_EPSILON)
      {
         averSumXgb = sumXgb / numberModelsXGB;
      }
   }

//   double res = ((averSumRf + averSumXgb + aversumGbm) / 3);
//
//   return ((averSumRf + averSumXgb + aversumGbm) / 3) > InpTreshold0;

   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,aquaLength);
      _arrLongPredRF.Add(averSumRf,aquaLength);
      _arrLongPredXGB.Add(averSumXgb,aquaLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,aquaLength);
      _arrShortPredRF.Add(averSumRf,aquaLength);
      _arrShortPredXGB.Add(averSumXgb,aquaLength);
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

   ////Aver 1 bars
   //result1 = GetAverPredPrevBar(direct,aquaLength,1,1) > InpTreshold1;
   
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,aquaLength,2,4) > InpTreshold2;
//   
//   //Aver 5 bars
//   result3 = GetAverPredPrevBar(direct,aquaLength,3,6) > InpTreshold3;
//
//   result4 = CheckAllModelsTreshold(InpTreshold4, InpTreshold5);

   return result4 || result1 || result2 || result3;
}

double CSignalBBM30::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalBBM30::CheckFType2(string direct, bool isS1 = false)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
      CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else
   {
      return false;
   }

   if(aquaLength < 1)
      return false;

   bool result = false;
   if(isS1)
   {
      if(direct == "Long")
      {
         result = _FArtS1.CArrFilter::CheckLongType2(aquaLength);
      }
      if(direct == "Short")
      {
         result = _FArtS1.CArrFilter::CheckShortType2(aquaLength);
      }

   } else {
      if(direct == "Long")
      {
         result = _FArt.CArrFilter::CheckLongType2(aquaLength);
      }
      if(direct == "Short")
      {
         result = _FArt.CArrFilter::CheckShortType2(aquaLength);
      }
   }

   return result;
}


CAreaWave* CSignalBBM30::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM30;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}


CAreaWave* CSignalBBM30::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM30;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}

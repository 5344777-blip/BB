#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBBM1.mqh"
//#include "Models\AUDUSD\ModelsAUDUSD.mqh"
//#include "Models\BTCUSD\ModelsBTCUSD.mqh"
//#include "Models\ETHUSD\ModelsETHUSD.mqh"
//#include "Models\EURCHF\ModelsEURCHF.mqh"
//#include "Models\EURGBP\ModelsEURGBP.mqh"
//#include "Models\EURUSD\ModelsEURUSD.mqh"
//#include "Models\GBPJPY\ModelsGBPJPY.mqh"
//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\DAX\ModelsDAX.mqh"
//#include "Models\GOLD\ModelsGOLD.mqh"
//#include "Models\USDCAD\ModelsUSDCAD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"
//#include "Models\TESLA\ModelsTESLA.mqh"


class CSignalBBM1 : public CSignal
{
   public: CSignalBBM1(CConfig* paramExpert);
   public: ~CSignalBBM1(){};

   private: bool MainEntryConditionsLong();
   private: bool MainEntryConditionsShort();
   private: virtual void CreatModel();
   private: virtual void CreatNewFields();
   public: virtual bool CheckModels(string direct);
   public: virtual bool CheckFType2(string direct, bool isS1 = false);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);

   protected: virtual CAreaWave* GetAreaOpenDealLong();
   protected: virtual CAreaWave* GetAreaOpenDealShort();
};


void CSignalBBM1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CBBM1GBPUSD_Filters();
      _FArt = new CBBM1GBPUSD_FiltersType2();
      _FArtS1 = new CBBM1GBPUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CBBM1USDJPY_Filters();
      _FArt = new CBBM1USDJPY_FiltersType2();
      _FArtS1 = new CBBM1USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CBBM1EURUSD_Filters();
      _FArt = new CBBM1EURUSD_FiltersType2();
      _FArtS1 = new CBBM1EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CBBM1EURGBP_Filters();
      _FArt = new CBBM1EURGBP_FiltersType2();
      _FArtS1 = new CBBM1EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CBBM1BTCUSD_Filters();
      _FArt = new CBBM1BTCUSD_FiltersType2();
      _FArtS1 = new CBBM1BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CBBM1AUDUSD_Filters();
      _FArt = new CBBM1AUDUSD_FiltersType2();
      _FArtS1 = new CBBM1AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CBBM1ETHUSD_Filters();
      _FArt = new CBBM1ETHUSD_FiltersType2();
      _FArtS1 = new CBBM1ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CBBM1EURCHF_Filters();
      _FArt = new CBBM1EURCHF_FiltersType2();
      _FArtS1 = new CBBM1EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CBBM1DAX_Filters();
      _FArt = new CBBM1DAX_FiltersType2();
      _FArtS1 = new CBBM1DAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CBBM1GOLD_Filters();
      _FArt = new CBBM1GOLD_FiltersType2();
      _FArtS1 = new CBBM1GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CBBM1NIKK225_Filters();
      _FArt = new CBBM1NIKK225_FiltersType2();
      _FArtS1 = new CBBM1NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CBBM1NQ100_Filters();
      _FArt = new CBBM1NQ100_FiltersType2();
      _FArtS1 = new CBBM1NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CBBM1NZDUSD_Filters();
      _FArt = new CBBM1NZDUSD_FiltersType2();
      _FArtS1 = new CBBM1NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CBBM1SILVER_Filters();
      _FArt = new CBBM1SILVER_FiltersType2();
      _FArtS1 = new CBBM1SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CBBM1SPX500_Filters();
      _FArt = new CBBM1SPX500_FiltersType2();
      _FArtS1 = new CBBM1SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CBBM1TESLA_Filters();
      _FArt = new CBBM1TESLA_FiltersType2();
      _FArtS1 = new CBBM1TESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CBBM1USDCAD_Filters();
      _FArt = new CBBM1USDCAD_FiltersType2();
      _FArtS1 = new CBBM1USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CBBM1WTI_Filters();
      _FArt = new CBBM1WTI_FiltersType2();
      _FArtS1 = new CBBM1WTI_FiltersS1Type2();
      return;
   }
   if(InpSymbol == GBPJPY)
   {
      _F = new CBBM1GBPJPY_Filters();
      _FArt = new CBBM1GBPJPY_FiltersType2();
      _FArtS1 = new CBBM1GBPJPY_FiltersS1Type2();
      return;
   }
}


void CSignalBBM1::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBBM1_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBBM1_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBBM1_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBBM1_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBBM1_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBBM1_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelBBM1_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBBM1_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBBM1_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBBM1_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBBM1_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBBM1_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == NZDUSD) {CreatModelBBM1_NZDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalBBM1::CSignalBBM1(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalBBM1::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* bb_120_M15 = ExtExpert.GetBB_120_M15();
   
   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(aqua == NULL || !aqua.Into())
      return false;

   double totalAquaSpecialBull = 0;
   for(int i=0; i <= arrayAqua.Total() - 1;i++)
   {
      if(arrayAqua.At(i).IsSpecial())
         totalAquaSpecialBull = totalAquaSpecialBull + 1;
   }

   if(totalAquaSpecialBull >= 2)
      return false;

//   if(bb_120.Lower(aqua.Length()) - bb_120_M5.Middle(aqua.Length()) < PointATR(test1))
//      return false;
//
//   if(bb_120.Lower(aqua.Length()) - bb_120_M15.Middle(aqua.Length()) < PointATR(2*test1))
//      return false;

   //if(bb_120.Delta(aqua.Length())  < PointATR(test1))
   //   return false;

   //if((bb_120.MA(aqua.Length()) - bb_120.MA(bb_120.IndexMinMA(400,aqua.Length()))) / bb_120.Delta(aqua.Length()) > test1)
   //   return false;
   
   if(aqua.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   bool touch34BB = false;
   for(int i = 1; i < aqua.Length(); i++)
   {
      if(Bar_M1(i).High() > bb_120.Middle(i) + 0.25 * bb_120.Delta(i))
         touch34BB = true;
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

   if(isWorkTimeNow && Bar_M1(1).Close() - Bar_M1(1).Open() > PointATR(_paramExpert.GetSetParam().barSize)
      && !touch34BB && Bar_M1(1).Close() < bb_120.Lower(1) + 0.2 * bb_120.Delta(1) && Bar_M1(1).Close() > bb_120.Lower(1))
   {
      if(((_F._modeNEW != _PRINT) && aqua.Length() <= 15) || ((_F._modeNEW == _PRINT) && (aqua.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalBBM1:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
   CCustomBB *bb_120 = ExtExpert.GetBB_120_M1();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* bb_120_M15 = ExtExpert.GetBB_120_M15();
   
   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(aqua == NULL || !aqua.Into())
      return false;

   double totalAquaSpecialBear = 0;
   for(int i=0; i <= arrayAqua.Total() - 1;i++)
   {
      if(arrayAqua.At(i).IsSpecial())
         totalAquaSpecialBear = totalAquaSpecialBear + 1;
   }

   if(totalAquaSpecialBear >= 2)
      return false;

//(bb_120.Lower(1) - MA_240.MA(1)) / (bb_120.Middle(1) - bb_120.Lower(1) + DBL_EPSILON);

//   if(bb_120_M5.Middle(aqua.Length()) - bb_120.Upper(aqua.Length()) < PointATR(test1))
//      return false;
//
//   if(bb_120_M15.Middle(aqua.Length()) - bb_120.Upper(aqua.Length()) < PointATR(2*test1))
//      return false;

   //if(bb_120.Delta(aqua.Length())  < PointATR(test1))
   //   return false;

   //if((bb_120.MA(bb_120.IndexMaxMA(400,aqua.Length())) - (bb_120.MA(aqua.Length()))) / bb_120.Delta(aqua.Length()) > test1)
   //   return false;
   
   
   if(aqua.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   bool touch34BB = false;
   for(int i = 1; i < aqua.Length(); i++)
   {
      if(Bar_M1(i).Low() < bb_120.Middle(i) - 0.25 * bb_120.Delta(i))
         touch34BB = true;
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

   if(isWorkTimeNow && Bar_M1(1).Open() - Bar_M1(1).Close() > PointATR(_paramExpert.GetSetParam().barSize)
      && !touch34BB && Bar_M1(1).Close() > bb_120.Upper(1) - 0.2 * bb_120.Delta(1) && Bar_M1(1).Close() < bb_120.Upper(1))
   {
      if(((_F._modeNEW != _PRINT) && aqua.Length() <= 15) || ((_F._modeNEW == _PRINT) && (aqua.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalBBM1::CheckModels(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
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
   if(aquaLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(aquaLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(aquaLength - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumGbm += value;
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / ((CArrayObj*)_arrayGBM.At(aquaLength - 1)).Total();
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   if(aquaLength <= _arrayRF.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayRF.At(aquaLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayRF.At(aquaLength - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumRf += value;
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / ((CArrayObj*)_arrayRF.At(aquaLength - 1)).Total();
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   if(aquaLength <= _arrayXGB.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(aquaLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(aquaLength - 1)).At(i)).PredictNorm(_F);
         AddValuePredictAllModels(value);
         sumXgb += value;
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(aquaLength - 1)).Total();
      }
   }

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
   bool result0 = false;
   bool result1 = false;
   bool result2 = false;
   bool result3 = false;
   
   if(aquaLength <= 10)
      return ((averSumRf + averSumXgb + aversumGbm) / 3) > InpTreshold0;

   //Aver 1 bars
   //if(aquaLength <= 2)
   //   result0 = GetAverPredPrevBar(direct,aquaLength,1,1) > InpTreshold0;

   //if(aquaLength <= 2)
   //result1 = GetAverPredPrevBar(direct,aquaLength,1,1) > InpTreshold1;

//   //Aver 2 bars
//   result2 = GetAverPredPrevBar(direct,aquaLength,4,2) > InpTreshold2;
//
//   //Aver 3 bars
//   result3 = GetAverPredPrevBar(direct,aquaLength,6,3) > InpTreshold3;
//
//   result4 = CheckAllModelsTreshold(InpTreshold4, InpTreshold5);

   return result1;

}

double CSignalBBM1::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
  return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBBM1::CheckFType2(string direct, bool isS1 = false)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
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


CAreaWave* CSignalBBM1::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}


CAreaWave* CSignalBBM1::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}

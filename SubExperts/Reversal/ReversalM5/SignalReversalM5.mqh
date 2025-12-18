#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertReversalM5.mqh"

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


class CSignalReversalM5 : public CSignal
{
   public: CSignalReversalM5(CConfig* paramExpert);
   public: ~CSignalReversalM5(){};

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


void CSignalReversalM5::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelReversalM5_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelReversalM5_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelReversalM5_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelReversalM5_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelReversalM5_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelReversalM5_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelReversalM5_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelReversalM5_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelReversalM5_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelReversalM5_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelReversalM5_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelReversalM5_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


void CSignalReversalM5::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CReversalM5GBPUSD_Filters();
      _FArt = new CReversalM5GBPUSD_FiltersType2();
      _FArtS1 = new CReversalM5GBPUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CReversalM5USDJPY_Filters();
      _FArt = new CReversalM5USDJPY_FiltersType2();
      _FArtS1 = new CReversalM5USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CReversalM5EURUSD_Filters();
      _FArt = new CReversalM5EURUSD_FiltersType2();
      _FArtS1 = new CReversalM5EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CReversalM5EURGBP_Filters();
      _FArt = new CReversalM5EURGBP_FiltersType2();
      _FArtS1 = new CReversalM5EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CReversalM5BTCUSD_Filters();
      _FArt = new CReversalM5BTCUSD_FiltersType2();
      _FArtS1 = new CReversalM5BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CReversalM5AUDUSD_Filters();
      _FArt = new CReversalM5AUDUSD_FiltersType2();
      _FArtS1 = new CReversalM5AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CReversalM5ETHUSD_Filters();
      _FArt = new CReversalM5ETHUSD_FiltersType2();
      _FArtS1 = new CReversalM5ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CReversalM5EURCHF_Filters();
      _FArt = new CReversalM5EURCHF_FiltersType2();
      _FArtS1 = new CReversalM5EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CReversalM5DAX_Filters();
      _FArt = new CReversalM5DAX_FiltersType2();
      _FArtS1 = new CReversalM5DAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CReversalM5GOLD_Filters();
      _FArt = new CReversalM5GOLD_FiltersType2();
      _FArtS1 = new CReversalM5GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CReversalM5NIKK225_Filters();
      _FArt = new CReversalM5NIKK225_FiltersType2();
      _FArtS1 = new CReversalM5NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CReversalM5NQ100_Filters();
      _FArt = new CReversalM5NQ100_FiltersType2();
      _FArtS1 = new CReversalM5NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CReversalM5NZDUSD_Filters();
      _FArt = new CReversalM5NZDUSD_FiltersType2();
      _FArtS1 = new CReversalM5NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CReversalM5SILVER_Filters();
      _FArt = new CReversalM5SILVER_FiltersType2();
      _FArtS1 = new CReversalM5SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CReversalM5SPX500_Filters();
      _FArt = new CReversalM5SPX500_FiltersType2();
      _FArtS1 = new CReversalM5SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CReversalM5TESLA_Filters();
      _FArt = new CReversalM5TESLA_FiltersType2();
      _FArtS1 = new CReversalM5TESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CReversalM5USDCAD_Filters();
      _FArt = new CReversalM5USDCAD_FiltersType2();
      _FArtS1 = new CReversalM5USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CReversalM5WTI_Filters();
      _FArt = new CReversalM5WTI_FiltersType2();
      _FArtS1 = new CReversalM5WTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CReversalM5GBPJPY_Filters();
      _FArt = new CReversalM5GBPJPY_FiltersType2();
      _FArtS1 = new CReversalM5GBPJPY_FiltersS1Type2();
      return;
   }
}


CSignalReversalM5::CSignalReversalM5(CConfig* paramExpert) : CSignal(paramExpert)
{
   CreatNewFields();
   CreatModel();
}


bool CSignalReversalM5::MainEntryConditionsLong()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBullM5;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(arrayOrange.Total() < 1 || !lastOrange.IsStart() || !lastOrange.Into())
      return false;

   if(lastOrange.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   datetime lastOrangeStart = arrayOrange.Total() > 0 ? lastOrange.Start() : 0;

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


   if(iHigh(_Symbol, PERIOD_M5, iHighest(_Symbol, PERIOD_M5, MODE_HIGH,100)) - bb_120.Upper(lastOrange.Length()) > PointATR(360))
      return false;

   if(isWorkTimeNow && Bar_M5(1).Close() - Bar_M5(1).Open() > PointATR(_paramExpert.GetSetParam().barSize))
   {
      if(((_F._modeNEW != _PRINT) && lastOrange.Length() <= 70) || ((_F._modeNEW == _PRINT) && (lastOrange.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalReversalM5:: MainEntryConditionsShort()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

   CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBearM5;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(arrayOrange.Total() < 1 || !lastOrange.IsStart() || !lastOrange.Into())
      return false;

   if(lastOrange.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   datetime lastOrangeStart = arrayOrange.Total() > 0 ? lastOrange.Start() : 0;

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


   if(bb_120.Lower(lastOrange.Length()) - iLow(_Symbol, PERIOD_M5, iLowest(_Symbol, PERIOD_M5, MODE_LOW,100)) > PointATR(360))
      return false;

   if(isWorkTimeNow && Bar_M5(1).Open() - Bar_M5(1).Close() > PointATR(_paramExpert.GetSetParam().barSize))
   {
      if(((_F._modeNEW != _PRINT) && lastOrange.Length() <= 70) || ((_F._modeNEW == _PRINT) && (lastOrange.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalReversalM5::CheckModelsTreshold(string direct, double treshold, double percentModels)
{
   int orangeLength = 0;
   if(direct == "Long")
   {
      CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBullM5;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else if(direct == "Short")
   {
      CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBearM5;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else
   {
      return false;
   }

   if (orangeLength < 1)
      return false;

   double value = 0;
   int numberModels = 0;
   int numberModelsBiggerTreshold = 0;
   if(orangeLength <= _arrayGBM.Total())
   {
      if((CArrayObj*)_arrayGBM.At(orangeLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(orangeLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayGBM.At(orangeLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayGBM.At(orangeLength - 1)).Total();
      }
   }

   if(orangeLength <= _arrayRF.Total())
   {
      if((CArrayObj*)_arrayRF.At(orangeLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayRF.At(orangeLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayRF.At(orangeLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayRF.At(orangeLength - 1)).Total();
      }
   }

   if(orangeLength <= _arrayXGB.Total())
   {
      if((CArrayObj*)_arrayXGB.At(orangeLength - 1) != NULL)
      {
         for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(orangeLength - 1)).Total(); i++)
         {
            value = ((CModel*)((CArrayObj*)_arrayXGB.At(orangeLength - 1)).At(i)).Predict(_F);
         }
         if(value > treshold)
         {
            numberModelsBiggerTreshold++;
         }
         numberModels += ((CArrayObj*)_arrayXGB.At(orangeLength - 1)).Total();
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


bool CSignalReversalM5::CheckModels(string direct)
{
   int orangeLength = 0;
   if(direct == "Long")
   {
      CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBullM5;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else if(direct == "Short")
   {
      CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBearM5;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else
   {
      return false;
   }

   if(orangeLength < 1)
      return false;

   double value = 0;
   double sumGbm = 0;
   double aversumGbm = 0;
   int numberModelsGBM = 0;
   if(orangeLength <= _arrayGBM.Total())
   {
      numberModelsGBM = ((CArrayObj*)_arrayGBM.At(orangeLength - 1)).Total();
      for(int i = 0; i < numberModelsGBM; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(orangeLength - 1)).At(i)).PredictNorm(_F);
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
   if(orangeLength <= _arrayRF.Total())
   {
      numberModelsRF = ((CArrayObj*)_arrayRF.At(orangeLength - 1)).Total();
      for(int i = 0; i < numberModelsRF; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayRF.At(orangeLength - 1)).At(i)).PredictNorm(_F);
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
   if(orangeLength <= _arrayXGB.Total())
   {
      numberModelsXGB = ((CArrayObj*)_arrayXGB.At(orangeLength - 1)).Total();
      for(int i = 0; i < numberModelsXGB; i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(orangeLength - 1)).At(i)).PredictNorm(_F);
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
      _arrLongPredGBM.Add(aversumGbm,orangeLength);
      _arrLongPredRF.Add(averSumRf,orangeLength);
      _arrLongPredXGB.Add(averSumXgb,orangeLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,orangeLength);
      _arrShortPredRF.Add(averSumRf,orangeLength);
      _arrShortPredXGB.Add(averSumXgb,orangeLength);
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
   //result1 = GetAverPredPrevBar(direct,orangeLength,1,1) > InpTreshold1;
   
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,orangeLength,2,4) > InpTreshold2;
//   
//   //Aver 5 bars
//   result3 = GetAverPredPrevBar(direct,orangeLength,3,6) > InpTreshold3;
//
//   result4 = CheckAllModelsTreshold(InpTreshold4, InpTreshold5);

   return result4 || result1 || result2 || result3;
}

double CSignalReversalM5::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalReversalM5::CheckFType2(string direct, bool isS1 = false)
{
   int orangeLength = 0;
   if(direct == "Long")
   {
      CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBullM5;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else if(direct == "Short")
   {
      CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBearM5;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else
   {
      return false;
   }

   if(orangeLength < 1)
      return false;

   bool result = false;
   if(isS1)
   {
      if(direct == "Long")
      {
         result = _FArtS1.CArrFilter::CheckLongType2(orangeLength);
      }
      if(direct == "Short")
      {
         result = _FArtS1.CArrFilter::CheckShortType2(orangeLength);
      }

   } else {
      if(direct == "Long")
      {
         result = _FArt.CArrFilter::CheckLongType2(orangeLength);
      }
      if(direct == "Short")
      {
         result = _FArt.CArrFilter::CheckShortType2(orangeLength);
      }
   }

   return result;
}


CArea* CSignalReversalM5::GetAreaOpenDealLong()
{
   CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBullM5;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   if(lastOrange == NULL || !lastOrange.Into())
      return NULL;

   return lastOrange;
}


CArea* CSignalReversalM5::GetAreaOpenDealShort()
{
   CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBearM5;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   if(lastOrange == NULL || !lastOrange.Into())
      return NULL;

   return lastOrange;
}

#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "..\..\..\Filter\Config.mqh"
#include "SubExpertReversal.mqh"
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


class CSignalReversal : public CSignal
{
   public: CSignalReversal(CConfig* paramExpert);
   public: ~CSignalReversal(){};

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


void CSignalReversal::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelReversal_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelReversal_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelReversal_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelReversal_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelReversal_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelReversal_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelReversal_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelReversal_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelReversal_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelReversal_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelReversal_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelReversal_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


void CSignalReversal::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CReversalGBPUSD_Filters();
      _FArt = new CReversalGBPUSD_FiltersType2();
      _FArtS1 = new CReversalGBPUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CReversalUSDJPY_Filters();
      _FArt = new CReversalUSDJPY_FiltersType2();
      _FArtS1 = new CReversalUSDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CReversalEURUSD_Filters();
      _FArt = new CReversalEURUSD_FiltersType2();
      _FArtS1 = new CReversalEURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CReversalEURGBP_Filters();
      _FArt = new CReversalEURGBP_FiltersType2();
      _FArtS1 = new CReversalEURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CReversalBTCUSD_Filters();
      _FArt = new CReversalBTCUSD_FiltersType2();
      _FArtS1 = new CReversalBTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CReversalAUDUSD_Filters();
      _FArt = new CReversalAUDUSD_FiltersType2();
      _FArtS1 = new CReversalAUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CReversalETHUSD_Filters();
      _FArt = new CReversalETHUSD_FiltersType2();
      _FArtS1 = new CReversalETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CReversalEURCHF_Filters();
      _FArt = new CReversalEURCHF_FiltersType2();
      _FArtS1 = new CReversalEURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CReversalDAX_Filters();
      _FArt = new CReversalDAX_FiltersType2();
      _FArtS1 = new CReversalDAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CReversalGOLD_Filters();
      _FArt = new CReversalGOLD_FiltersType2();
      _FArtS1 = new CReversalGOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CReversalNIKK225_Filters();
      _FArt = new CReversalNIKK225_FiltersType2();
      _FArtS1 = new CReversalNIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CReversalNQ100_Filters();
      _FArt = new CReversalNQ100_FiltersType2();
      _FArtS1 = new CReversalNQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CReversalNZDUSD_Filters();
      _FArt = new CReversalNZDUSD_FiltersType2();
      _FArtS1 = new CReversalNZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CReversalSILVER_Filters();
      _FArt = new CReversalSILVER_FiltersType2();
      _FArtS1 = new CReversalSILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CReversalSPX500_Filters();
      _FArt = new CReversalSPX500_FiltersType2();
      _FArtS1 = new CReversalSPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CReversalTESLA_Filters();
      _FArt = new CReversalTESLA_FiltersType2();
      _FArtS1 = new CReversalTESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CReversalUSDCAD_Filters();
      _FArt = new CReversalUSDCAD_FiltersType2();
      _FArtS1 = new CReversalUSDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CReversalWTI_Filters();
      _FArt = new CReversalWTI_FiltersType2();
      _FArtS1 = new CReversalWTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CReversalGBPJPY_Filters();
      _FArt = new CReversalGBPJPY_FiltersType2();
      _FArtS1 = new CReversalGBPJPY_FiltersS1Type2();
      return;
   }
}


CSignalReversal::CSignalReversal(CConfig* paramExpert) : CSignal(paramExpert)
{
   CreatNewFields();
   CreatModel();
}


bool CSignalReversal::MainEntryConditionsLong()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBull;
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


   if(iHigh(_Symbol, PERIOD_M15, iHighest(_Symbol, PERIOD_M15, MODE_HIGH,100)) - bb_120.Upper(lastOrange.Length()) > PointATR(360))
      return false;

   if(isWorkTimeNow && Bar(1).Close() - Bar(1).Open() > PointATR(_paramExpert.GetSetParam().barSize)) 
   {
      if(((_F._modeNEW != _PRINT) && lastOrange.Length() <= 70) || ((_F._modeNEW == _PRINT) && (lastOrange.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }

   return false;
}


bool CSignalReversal:: MainEntryConditionsShort()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();

   CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBear;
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


   if(bb_120.Lower(lastOrange.Length()) - iLow(_Symbol, PERIOD_M15, iLowest(_Symbol, PERIOD_M15, MODE_LOW,100)) > PointATR(360))
      return false;

   if(isWorkTimeNow && Bar(1).Open() - Bar(1).Close() > PointATR(_paramExpert.GetSetParam().barSize))
   {
      if(((_F._modeNEW != _PRINT) && lastOrange.Length() <= 70) || ((_F._modeNEW == _PRINT) && (lastOrange.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }

   return false;
}


bool CSignalReversal::CheckModelsTreshold(string direct, double treshold, double percentModels)
{
   int orangeLength = 0;
   if(direct == "Long")
   {
      CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBull;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else if(direct == "Short")
   {
      CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBear;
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


bool CSignalReversal::CheckModels(string direct)
{
   int orangeLength = 0;
   if(direct == "Long")
   {
      CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBull;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else if(direct == "Short")
   {
      CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBear;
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

double CSignalReversal::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalReversal::CheckFType2(string direct, bool isS1 = false)
{
   int orangeLength = 0;
   if(direct == "Long")
   {
      CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBull;
      CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);
      orangeLength = lastOrange.Length();
   }
   else if(direct == "Short")
   {
      CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBear;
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


CArea* CSignalReversal::GetAreaOpenDealLong()
{
   CArrayOrangeBull *arrayOrange = ExtExpert.arrayOrangeBull;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   if(lastOrange == NULL || !lastOrange.Into())
      return NULL;

   return lastOrange;
}


CArea* CSignalReversal::GetAreaOpenDealShort()
{
   CArrayOrangeBear *arrayOrange = ExtExpert.arrayOrangeBear;
   CAreaWave *lastOrange = arrayOrange.At(arrayOrange.Total() - 1);

   if(lastOrange == NULL || !lastOrange.Into())
      return NULL;

   return lastOrange;
}

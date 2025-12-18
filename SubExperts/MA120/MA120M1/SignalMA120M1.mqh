#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertMA120M1.mqh"
//#include "Models\AUDUSD\ModelsAUDUSD.mqh"
//#include "Models\BTCUSD\ModelsBTCUSD.mqh"
//#include "Models\ETHUSD\ModelsETHUSD.mqh"
//#include "Models\EURCHF\ModelsEURCHF.mqh"
//#include "Models\EURGBP\ModelsEURGBP.mqh"
//#include "Models\EURUSD\ModelsEURUSD.mqh"
//#include "Models\GBPJPY\ModelsGBPJPY.mqh"
//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\GOLD\ModelsGOLD.mqh"
//#include "Models\USDCAD\ModelsUSDCAD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"


class CSignalMA120M1 : public CSignal
{
   public: CSignalMA120M1(CConfig* paramExpert);
   public: ~CSignalMA120M1(){};

   private: bool MainEntryConditionsLong();
   private: bool MainEntryConditionsShort();

   private: virtual void CreatNewFields();
   private: virtual void CreatModel();

   public: virtual bool CheckModels(string direct);
   public: virtual bool CheckFType2(string direct, bool isS1 = false);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);

   protected: virtual CArea* GetAreaOpenDealLong();
   protected: virtual CArea* GetAreaOpenDealShort();
};


void CSignalMA120M1::CreatNewFields()
{
   if(InpSymbol == GBPUSD)
   {
      _F = new CMA120M1GBPUSD_Filters();
      _FArt = new CMA120M1GBPUSD_FiltersType2();
      _FArtS1 = new CMA120M1GBPUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F = new CMA120M1USDJPY_Filters();
      _FArt = new CMA120M1USDJPY_FiltersType2();
      _FArtS1 = new CMA120M1USDJPY_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F = new CMA120M1EURUSD_Filters();
      _FArt = new CMA120M1EURUSD_FiltersType2();
      _FArtS1 = new CMA120M1EURUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F = new CMA120M1EURGBP_Filters();
      _FArt = new CMA120M1EURGBP_FiltersType2();
      _FArtS1 = new CMA120M1EURGBP_FiltersS1Type2();
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F = new CMA120M1BTCUSD_Filters();
      _FArt = new CMA120M1BTCUSD_FiltersType2();
      _FArtS1 = new CMA120M1BTCUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F = new CMA120M1AUDUSD_Filters();
      _FArt = new CMA120M1AUDUSD_FiltersType2();
      _FArtS1 = new CMA120M1AUDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F = new CMA120M1ETHUSD_Filters();
      _FArt = new CMA120M1ETHUSD_FiltersType2();
      _FArtS1 = new CMA120M1ETHUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F = new CMA120M1EURCHF_Filters();
      _FArt = new CMA120M1EURCHF_FiltersType2();
      _FArtS1 = new CMA120M1EURCHF_FiltersS1Type2();
      return;
   }

   if(InpSymbol == DAX)
   {
      _F = new CMA120M1DAX_Filters();
      _FArt = new CMA120M1DAX_FiltersType2();
      _FArtS1 = new CMA120M1DAX_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F = new CMA120M1GOLD_Filters();
      _FArt = new CMA120M1GOLD_FiltersType2();
      _FArtS1 = new CMA120M1GOLD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F = new CMA120M1NIKK225_Filters();
      _FArt = new CMA120M1NIKK225_FiltersType2();
      _FArtS1 = new CMA120M1NIKK225_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F = new CMA120M1NQ100_Filters();
      _FArt = new CMA120M1NQ100_FiltersType2();
      _FArtS1 = new CMA120M1NQ100_FiltersS1Type2();
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F = new CMA120M1NZDUSD_Filters();
      _FArt = new CMA120M1NZDUSD_FiltersType2();
      _FArtS1 = new CMA120M1NZDUSD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F = new CMA120M1SILVER_Filters();
      _FArt = new CMA120M1SILVER_FiltersType2();
      _FArtS1 = new CMA120M1SILVER_FiltersS1Type2();
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F = new CMA120M1SPX500_Filters();
      _FArt = new CMA120M1SPX500_FiltersType2();
      _FArtS1 = new CMA120M1SPX500_FiltersS1Type2();
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F = new CMA120M1TESLA_Filters();
      _FArt = new CMA120M1TESLA_FiltersType2();
      _FArtS1 = new CMA120M1TESLA_FiltersS1Type2();
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F = new CMA120M1USDCAD_Filters();
      _FArt = new CMA120M1USDCAD_FiltersType2();
      _FArtS1 = new CMA120M1USDCAD_FiltersS1Type2();
      return;
   }

   if(InpSymbol == WTI)
   {
      _F = new CMA120M1WTI_Filters();
      _FArt = new CMA120M1WTI_FiltersType2();
      _FArtS1 = new CMA120M1WTI_FiltersS1Type2();
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F = new CMA120M1GBPJPY_Filters();
      _FArt = new CMA120M1GBPJPY_FiltersType2();
      _FArtS1 = new CMA120M1GBPJPY_FiltersS1Type2();
      return;
   }
}


void CSignalMA120M1::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelMA120M1_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelMA120M1_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelMA120M1_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelMA120M1_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelMA120M1_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelMA120M1_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelMA120M1_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelMA120M1_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelMA120M1_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelMA120M1_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelMA120M1_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelMA120M1_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalMA120M1::CSignalMA120M1(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalMA120M1::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(arrayBlue.Total() < 1 || blue.IsSpecial() || !blue.Into())
      return false;

   if(arrayBlue.Total() >= 3 )
      return false;

   if(blue.Length() == 1)
   {
      CleanLongArrayResultsModel();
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

   if(isWorkTimeNow && (Bar_M1(1).Close() - bb_120_M1.MA(1) < 0.25 * bb_120_M1.Delta(1)) && Bar_M1(1).Close() > bb_120_M1.MA(1))
   {
      if(((_F._modeNEW != _PRINT) && blue.Length() <= 20) || ((_F._modeNEW == _PRINT) && (blue.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA120M1:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
   CCustomBB* bb_120_M1 = ExtExpert.GetBB_120_M1();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(arrayBlue.Total() < 1 || blue.IsSpecial() || !blue.Into())
      return false;

   if(arrayBlue.Total() >= 3 )
      return false;

   if(blue.Length() == 1)
   {
      CleanShortArrayResultsModel();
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

   if(isWorkTimeNow && (bb_120_M1.MA(1) - Bar_M1(1).Close() < 0.25 * bb_120_M1.Delta(1)) && Bar_M1(1).Close() < bb_120_M1.MA(1))
   {
      if(((_F._modeNEW != _PRINT) && blue.Length() <= 20) || ((_F._modeNEW == _PRINT) && (blue.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA120M1::CheckModels(string direct)
{
   int blueLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayBlue = wave.GetArrayBlue();
      CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABear *arrayBlue = wave.GetArrayBlue();
      CArea *blue =  arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else
   {
      return false;
   }

   if (blueLength < 1)
      return false;

   double value = 0;
   double sumGbm = 0;
   double aversumGbm = 0;
   if(blueLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(blueLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(blueLength - 1)).At(i)).Predict(_F);
         AddValuePredictAllModels(value);
         sumGbm += value;
      }
      if(sumGbm > DBL_EPSILON)
      {
         aversumGbm = sumGbm / ((CArrayObj*)_arrayGBM.At(blueLength - 1)).Total();
      }
   }

   double sumRf = 0;
   double averSumRf = 0;
   if(blueLength <= _arrayRF.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayRF.At(blueLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayRF.At(blueLength - 1)).At(i)).Predict(_F);
         AddValuePredictAllModels(value);
         sumRf += value;
      }
      if(sumRf > DBL_EPSILON)
      {
         averSumRf = sumRf / ((CArrayObj*)_arrayRF.At(blueLength - 1)).Total();
      }
   }

   double sumXgb = 0;
   double averSumXgb = 0;
   if(blueLength <= _arrayXGB.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(blueLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(blueLength - 1)).At(i)).Predict(_F);
         AddValuePredictAllModels(value);
         sumXgb += value;
      }
      if(sumXgb > DBL_EPSILON)
      {
         averSumXgb = sumXgb / ((CArrayObj*)_arrayXGB.At(blueLength - 1)).Total();
      }
   }


   if(direct == "Long")
   {
      _arrLongPredGBM.Add(aversumGbm,blueLength);
      _arrLongPredRF.Add(averSumRf,blueLength);
      _arrLongPredXGB.Add(averSumXgb,blueLength);
   }
   else if(direct == "Short")
   {
      _arrShortPredGBM.Add(aversumGbm,blueLength);
      _arrShortPredRF.Add(averSumRf,blueLength);
      _arrShortPredXGB.Add(averSumXgb,blueLength);
   }

   int existModelsGBM = (aversumGbm > 0 ? 1 : 0);
   int existModelsRF = (averSumRf > 0 ? 1 : 0);
   int existModelsXGB = (averSumXgb > 0 ? 1 : 0);

   if(existModelsGBM + existModelsRF + existModelsXGB <= 0)
   {
      return false;
   }

   bool result = false;
   bool result1 = false;
   bool result2 = false;
   bool result3 = false;

   //Aver 2 bars
   result1 = GetAverPredPrevBar(direct,blueLength,4,2) > InpTreshold1;
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,blueLength,6,3) > InpTreshold2;
   //Aver 5 bars
   result3 = GetAverPredPrevBar(direct,blueLength,10,5) > InpTreshold3;

   result = result1 || result2 || result3;

   return result;
}


double CSignalMA120M1::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM - 0.25) * (avAvSumGBM > 0 ? 1 : 0) / 0.5  + (avAvSumRF - 0.15) * (avAvSumRF > 0 ? 1 : 0) / 0.7 + (avAvSumXGB - 0.32) * (avAvSumXGB > 0 ? 1 : 0) / 0.36) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalMA120M1::CheckFType2(string direct, bool isS1 = false)
{
   int blueLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayBlue = wave.GetArrayBlue();
      CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABear *arrayBlue = wave.GetArrayBlue();
      CArea *blue =  arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else
   {
      return false;
   }

   if (blueLength < 1)
      return false;

   bool result = false;
   if(isS1)
   {
      if(direct == "Long")
      {
         result = _FArtS1.CArrFilter::CheckLongType2(blueLength);
      }
      if(direct == "Short")
      {
         result = _FArtS1.CArrFilter::CheckShortType2(blueLength);
      }

   } else {
      if(direct == "Long")
      {
         result = _FArt.CArrFilter::CheckLongType2(blueLength);
      }
      if(direct == "Short")
      {
         result = _FArt.CArrFilter::CheckShortType2(blueLength);
      }
   }

   return result;
}


CArea* CSignalMA120M1::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);

   if(arrayBlue.Total() < 1 || blue == NULL || blue.IsSpecial() || !blue.Into())
      return NULL;

   return blue;
}


CArea* CSignalMA120M1::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayBlue = wave.GetArrayBlue();
   CArea *blue =  arrayBlue.At(arrayBlue.Total() - 1);

   if(arrayBlue.Total() < 1 || blue == NULL || blue.IsSpecial() || !blue.Into())
      return NULL;

   return blue;
}

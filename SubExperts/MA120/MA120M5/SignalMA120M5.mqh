#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertMA120M5.mqh"

#include "Filters\MA120M5BaseFiltersAll.mqh"
#include "Filters\MA120M5BaseFiltersML.mqh"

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


class CSignalMA120M5 : public CSignal
{
   public: CSignalMA120M5(CConfig* paramExpert);
   public: ~CSignalMA120M5(){};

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


void CSignalMA120M5::CreatNewFields()
{
   _F_All = new CMA120M5BaseFiltersAll();
   _F_ML = new CMA120M5BaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CMA120M5GBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CMA120M5USDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CMA120M5EURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CMA120M5EURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CMA120M5BTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CMA120M5AUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CMA120M5ETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CMA120M5EURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CMA120M5DAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CMA120M5GOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CMA120M5NIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CMA120M5NQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CMA120M5NZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CMA120M5SILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CMA120M5SPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CMA120M5TESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CMA120M5USDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CMA120M5WTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CMA120M5GBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


void CSignalMA120M5::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelMA120M5_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelMA120M5_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelMA120M5_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelMA120M5_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelMA120M5_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelMA120M5_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelMA120M5_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelMA120M5_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelMA120M5_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelMA120M5_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelMA120M5_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelMA120M5_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalMA120M5::CSignalMA120M5(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalMA120M5::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();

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

   if(isWorkTimeNow && (Bar_M5(1).Close() - bb_120_M5.MA(1) < 0.25 * bb_120_M5.Delta(1)) && Bar_M5(1).Close() > bb_120_M5.MA(1))
   {
      if(((_F_ML._mode != _PRINT) && blue.Length() <= 20) || ((_F_ML._mode == _PRINT) && (blue.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA120M5:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
   CCustomBB* bb_120_M5 = ExtExpert.GetBB_120_M5();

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

   if(isWorkTimeNow && (bb_120_M5.MA(1) - Bar_M5(1).Close() < 0.25 * bb_120_M5.Delta(1)) && Bar_M5(1).Close() < bb_120_M5.MA(1))
   {
      if(((_F_ML._mode != _PRINT) && blue.Length() <= 20) || ((_F_ML._mode == _PRINT) && (blue.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
   }


   return false;
}


bool CSignalMA120M5::CheckModels(string direct)
{
   int blueLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayBlue = wave.GetArrayBlue();
      CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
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
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(blueLength - 1)).At(i)).Predict(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayRF.At(blueLength - 1)).At(i)).Predict(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(blueLength - 1)).At(i)).Predict(_F_ML);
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
   if (result)
   {
      return result;
   }

   result = CheckAllModelsTreshold(InpTreshold3, InpTreshold4);
   if (result)
   {
      return result;
   }

   return false;
}


double CSignalMA120M5::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM - 0.25) * (avAvSumGBM > 0 ? 1 : 0) / 0.5  + (avAvSumRF - 0.15) * (avAvSumRF > 0 ? 1 : 0) / 0.7 + (avAvSumXGB - 0.32) * (avAvSumXGB > 0 ? 1 : 0) / 0.36) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalMA120M5::Check(string direct)
{
   int blueLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayMABull *arrayBlue = wave.GetArrayBlue();
      CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);
      blueLength = blue.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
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
   if(direct == "Long")
   {
      result = _F_Super.CArrFilter::CheckLong(blueLength);
   }
   if(direct == "Short")
   {
      result = _F_Super.CArrFilter::CheckShort(blueLength);
   }


   return result;
}


CArea* CSignalMA120M5::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABull *arrayBlue = wave.GetArrayBlue();
   CArea *blue = arrayBlue.At(arrayBlue.Total() - 1);

   if(arrayBlue.Total() < 1 || blue == NULL || blue.IsSpecial() || !blue.Into())
      return NULL;

   return blue;
}


CArea* CSignalMA120M5::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayMABear *arrayBlue = wave.GetArrayBlue();
   CArea *blue =  arrayBlue.At(arrayBlue.Total() - 1);

   if(arrayBlue.Total() < 1 || blue == NULL || blue.IsSpecial() || !blue.Into())
      return NULL;

   return blue;
}

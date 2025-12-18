#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBBM5.mqh"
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

#include "Filters\BBM5BaseFiltersAll.mqh"
#include "Filters\BBM5BaseFiltersML.mqh"

class CSignalBBM5 : public CSignal
{
   public: CSignalBBM5(CConfig* paramExpert);
   public: ~CSignalBBM5(void){};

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


void CSignalBBM5::CreatNewFields()
{
   _F_All = new CBBM5BaseFiltersAll();
   _F_ML = new CBBM5BaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CBBM5GBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CBBM5USDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CBBM5EURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CBBM5EURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CBBM5BTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CBBM5AUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CBBM5ETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CBBM5EURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CBBM5DAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CBBM5GOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CBBM5NIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CBBM5NQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CBBM5NZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CBBM5SILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CBBM5SPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CBBM5TESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CBBM5USDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CBBM5WTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CBBM5GBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


void CSignalBBM5::CreatModel()
{
//if(InpSymbol == GBPUSD) {CreatModelBBM5_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == AUDUSD) {CreatModelBBM5_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == BTCUSD) {CreatModelBBM5_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == ETHUSD) {CreatModelBBM5_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == EURCHF) {CreatModelBBM5_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == EURGBP) {CreatModelBBM5_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == EURUSD) {CreatModelBBM5_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == GBPJPY) {CreatModelBBM5_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == TESLA) {CreatModelBBM5_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == DAX) {CreatModelBBM5_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == GOLD) {CreatModelBBM5_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
//if(InpSymbol == USDJPY) {CreatModelBBM5_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalBBM5::CSignalBBM5(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalBBM5::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_360_M5 = ExtExpert.GetBB_360_M5();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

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

   int waveLength = (wave != NULL) ? wave.Length() : 0;
   double deltaBBPenetration = INT_MIN;
   for(int i=1;i <= aqua.Length();i++)
     {
      deltaBBPenetration = MathMax(deltaBBPenetration,bb_120.Lower(i) - Bar_M5(i).Low());
     }

   if(aqua.Length() == 1)
     {
      CleanLongArrayResultsModel();
     }

   bool touch34BB = false;
   for(int i = 1; i < aqua.Length(); i++)
     {
      if(Bar_M5(i).High() > bb_120.Middle(i) + 0.25 * bb_120.Delta(i))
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

   if(isWorkTimeNow && Bar_M5(1).Close() - Bar_M5(1).Open() > PointATR(_paramExpert.GetSetParam().BarSize) && !touch34BB && Bar_M5(1).Close() < bb_120.Lower(1) + _paramExpert.GetSetParam().BorderHighFromLevel_BB * bb_120.Delta(1) 
      && Bar_M5(1).Close() > bb_120.Lower(1) + _paramExpert.GetSetParam().BorderLowFromLevel_BB * bb_120.Delta(1))
     {
      if(((_F_ML._mode != _PRINT) && aqua.Length() <= 15) || ((_F_ML._mode == _PRINT) && (aqua.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
     }


   return false;
}


bool CSignalBBM5:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120H1 = ExtExpert.GetBB_480_M15();
   CCustomBB* BB_360_M5 = ExtExpert.GetBB_360_M5();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();
   CCustomBB* BB_120_M1 = ExtExpert.GetBB_120_M1();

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

   if(aqua.Length() == 1)
     {
      CleanShortArrayResultsModel();
     }

   double deltaBBPenetration = INT_MIN;
   int waveLength = (wave != NULL) ? wave.Length() : 0;

   for(int i=1;i <= aqua.Length();i++)
     {
      deltaBBPenetration = MathMax(deltaBBPenetration,Bar_M5(i).High() - bb_120.Upper(i));
     }

   bool touch34BB = false;
   for(int i = 1; i < aqua.Length(); i++)
     {
      if(Bar_M5(i).Low() < bb_120.Middle(i) - 0.25 * bb_120.Delta(i))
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

   if(isWorkTimeNow && Bar_M5(1).Open() - Bar_M5(1).Close() > PointATR(_paramExpert.GetSetParam().BarSize)
      && !touch34BB && Bar_M5(1).Close() > bb_120.Upper(1) - + _paramExpert.GetSetParam().BorderHighFromLevel_BB * bb_120.Delta(1) 
      && Bar_M5(1).Close() < bb_120.Upper(1) - _paramExpert.GetSetParam().BorderLowFromLevel_BB * bb_120.Delta(1))
     {
      if(((_F_ML._mode != _PRINT) && aqua.Length() <= 15) || ((_F_ML._mode == _PRINT) && (aqua.Length() == InpNumberBarPrint)))
         return true;
      else
         return false;
     }


   return false;
}


bool CSignalBBM5::CheckModels(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
     {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
     }
   else
      if(direct == "Short")
        {
         CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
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
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(aquaLength - 1)).At(i)).PredictNorm(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayRF.At(aquaLength - 1)).At(i)).PredictNorm(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(aquaLength - 1)).At(i)).PredictNorm(_F_ML);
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
   else
      if(direct == "Short")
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
      return ((averSumRf + averSumXgb + aversumGbm) / 3) > InpTreshold1;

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


double CSignalBBM5::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBBM5::Check(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
     {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
     }
   else
      if(direct == "Short")
        {
         CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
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
   if(direct == "Long")
   {
      result = _F_Super.CArrFilter::CheckLong(aquaLength);
   }
   if(direct == "Short")
   {
      result = _F_Super.CArrFilter::CheckShort(aquaLength);
   }


   return result;
}


CAreaWave* CSignalBBM5::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullM5;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}


CAreaWave* CSignalBBM5::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearM5;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}

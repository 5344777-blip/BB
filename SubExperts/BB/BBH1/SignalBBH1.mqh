#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBBH1.mqh"
#include "Filters\BBH1BaseFiltersAll.mqh"
#include "Filters\BBH1BaseFiltersML.mqh"
//#include "Models\AUDUSD\ModelsAUDUSD.mqh"
//#include "Models\BTCUSD\ModelsBTCUSD.mqh"
//#include "Models\ETHUSD\ModelsETHUSD.mqh"
//#include "Models\EURCHF\ModelsEURCHF.mqh"
//#include "Models\EURGBP\ModelsEURGBP.mqh"
//#include "Models\EURUSD\ModelsEURUSD.mqh"
//#include "Models\DAX\ModelsDAX.mqh"
//#include "Models\GBPJPY\ModelsGBPJPY.mqh"
//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\GOLD\ModelsGOLD.mqh"
//#include "Models\USDCAD\ModelsUSDCAD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"
//#include "Models\TESLA\ModelsTESLA.mqh"


class CSignalBBH1 : public CSignal
{
   public: CSignalBBH1(CConfig* paramExpert);
   public: ~CSignalBBH1(){};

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


void CSignalBBH1::CreatNewFields()
{
   _F_All = new CBBH1BaseFiltersAll();
   _F_ML = new CBBH1BaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CBBH1GBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CBBH1USDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CBBH1EURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CBBH1EURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CBBH1BTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CBBH1AUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CBBH1ETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CBBH1EURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CBBH1DAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CBBH1GOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CBBH1NIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CBBH1NQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CBBH1NZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CBBH1SILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CBBH1SPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CBBH1TESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CBBH1USDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CBBH1WTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CBBH1GBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


void CSignalBBH1::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBBH1_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBBH1_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBBH1_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBBH1_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBBH1_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBBH1_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelBBH1_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBBH1_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBBH1_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBBH1_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBBH1_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBBH1_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalBBH1::CSignalBBH1(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalBBH1::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   if(aqua == NULL || !aqua.Into())
      return false;

   if(aqua.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

//PointATR(_paramExpert.GetSetParam().BarSize))

   if(Bar(1). Close() - Bar(1).Open() < PointATR(-200))
      return false;
      
   if(Bar(1).Close() < bb_120.Middle(1) - 0.35 * bb_120.Delta(1) && Bar(1).Close() > bb_120.Lower(1))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && aqua.Length() <= 20) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (aqua.Length() == InpNumberBarPrint)))
         return true;
   }


   return false;
}


bool CSignalBBH1:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   if(aqua == NULL || !aqua.Into())
      return false;

   if(aqua.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

//PointATR(_paramExpert.GetSetParam().BarSize))

   if(Bar(1).Open() - Bar(1). Close() < PointATR(-200))
      return false;

   if(Bar(1).Close() > bb_120.Middle(1) + 0.35 * bb_120.Delta(1) && Bar(1).Close() < bb_120.Upper(1))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT) && aqua.Length() <= 20) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && (aqua.Length() == InpNumberBarPrint)))
         return true;
   }


   return false;
}


bool CSignalBBH1::CheckModels(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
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
   double sumGbm = 0;
   double aversumGbm = 0;
   if(aquaLength <= _arrayGBM.Total())
   {
      for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(aquaLength - 1)).Total(); i++)
      {
         value = ((CModel*)((CArrayObj*)_arrayGBM.At(aquaLength - 1)).At(i)).Predict(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayRF.At(aquaLength - 1)).At(i)).Predict(_F_ML);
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
         value = ((CModel*)((CArrayObj*)_arrayXGB.At(aquaLength - 1)).At(i)).Predict(_F_ML);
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

return true;
return true;
return true;

   if(existModelsGBM + existModelsRF + existModelsXGB <= 0)
   {
      return false;
   }


   bool result1 = false;
   bool result2 = false;
   bool result3 = false;

   //Aver 2 bars
   result1 = GetAverPredPrevBar(direct,aquaLength,4,2) > InpTreshold1;
   //Aver 3 bars
   result2 = GetAverPredPrevBar(direct,aquaLength,6,3) > InpTreshold2;

   return false;
 }


double CSignalBBH1::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM - 0.25) * (avAvSumGBM > 0 ? 1 : 0) / 0.5  + (avAvSumRF - 0.15) * (avAvSumRF > 0 ? 1 : 0) / 0.7 + (avAvSumXGB - 0.32) * (avAvSumXGB > 0 ? 1 : 0) / 0.36) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalBBH1::Check(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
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


CArea* CSignalBBH1::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}


CArea* CSignalBBH1::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}

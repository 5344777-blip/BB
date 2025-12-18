#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertBB.mqh"
#include "Filters\BBBaseFiltersAll.mqh"
#include "Filters\BBBaseFiltersML.mqh"
//#include "Models\AUDUSD\ModelsAUDUSD.mqh"
//#include "Models\BTCUSD\ModelsBTCUSD.mqh"
//#include "Models\ETHUSD\ModelsETHUSD.mqh"
//#include "Models\EURCHF\ModelsEURCHF.mqh"
//#include "Models\EURGBP\ModelsEURGBP.mqh"
#include "Models\EURUSD\InitModelsEURUSD.mqh"
//#include "Models\GBPJPY\ModelsGBPJPY.mqh"
//#include "Models\GBPUSD\ModelsGBPUSD.mqh"
//#include "Models\TESLA\ModelsTESLA.mqh"
//#include "Models\GOLD\ModelsGOLD.mqh"
//#include "Models\DAX\ModelsDAX.mqh"
//#include "Models\NZDUSD\ModelsNZDUSD.mqh"
//#include "Models\USDCAD\ModelsUSDCAD.mqh"
//#include "Models\USDJPY\ModelsUSDJPY.mqh"


class CSignalBB : public CSignal
{
   public: CSignalBB(CConfig* paramExpert);
   public: ~CSignalBB(){};

   private: bool MainEntryConditionsLong();
   private: bool MainEntryConditionsShort();
   private: virtual void CreatNewFields();
   private: virtual void CreatModel();
   public: virtual bool CheckModels(string direct);
   public: virtual bool CheckModelsTreshold(string direct, double treshold, double percentModels);
   public: virtual bool Check(string direct);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB);

   protected: virtual CArea* GetAreaOpenDealLong();
   protected: virtual CArea* GetAreaOpenDealShort();
};


void CSignalBB::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelBB_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelBB_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelBB_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelBB_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelBB_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelBB_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   if(InpSymbol == EURUSD) {CreatModelBB_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelBB_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelBB_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelBB_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelBB_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelBB_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


void CSignalBB::CreatNewFields()
{
   _F_All = new CBBBaseFiltersAll();
   _F_ML = new CBBBaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CBBGBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CBBUSDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CBBEURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CBBEURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CBBBTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CBBAUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CBBETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CBBEURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CBBDAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CBBGOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CBBNIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CBBNQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CBBNZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CBBSILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CBBSPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CBBTESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CBBUSDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CBBWTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CBBGBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


CSignalBB::CSignalBB(CConfig* paramExpert) : CSignal(paramExpert)
{
   CreatNewFields();
   CreatModel();
}


bool CSignalBB::MainEntryConditionsLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(aqua == NULL || !aqua.Into())
      return false;

   if(aqua.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }

   _levelLong = bb_120.Lower(aqua.Length());

   int waveLength = (wave != NULL) ? wave.Length() : 0;
   double deltaBBPenetration = INT_MIN;
   for(int i=1;i <= aqua.Length();i++)
   {
      deltaBBPenetration = MathMax(deltaBBPenetration,bb_120.Lower(i) - Bar(i).Low());
   }

   bool touch34BB = false;
   for(int i = 1; i < aqua.Length(); i++)
   {
      if(Bar(i).High() > bb_120.Middle(i) + 0.24 * bb_120.Delta(i))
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
   
   if(touch34BB)
      return false;

   if(!isWorkTimeNow)
      return false;
   
   if(Bar(1).Close() - Bar(1).Open() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;

   if(Bar(1).Close() < bb_120.Lower(1) + _paramExpert.GetSetParam().BorderLowFromLevel_BB * bb_120.Delta(1))
      return false;

   if(Bar(1).Close() < bb_120.Lower(1) + _paramExpert.GetSetParam().BorderHighFromLevel_BB * bb_120.Delta(1))
   {
      if(((_F_ML._mode != _PRINT) && aqua.Length() <= 15) || (((_F_ML._mode == _PRINT) || (_F_All._mode == _PRINT)) && (aqua.Length() == InpNumberBarPrint)))
         return true;
   }


   return false;
}


bool CSignalBB:: MainEntryConditionsShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   CCustomBB *bb_120 = ExtExpert.GetBB_120_M15();
   CCustomBB *bb_120_M5 = ExtExpert.GetBB_120_M5();

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   if(aqua == NULL || !aqua.Into())
      return false;

   if(aqua.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   _levelShort = bb_120.Upper(aqua.Length());

   int waveLength = (wave != NULL) ? wave.Length() : 0;
   double deltaBBPenetration = INT_MIN;
   for(int i=1;i <= aqua.Length();i++)
   {
      deltaBBPenetration = MathMax(deltaBBPenetration,Bar(i).High() - bb_120.Upper(i));
   }
  
   bool touch34BB = false;
   for(int i = 1; i < aqua.Length(); i++)
   {
      if(Bar(i).Low() < bb_120.Middle(i) - 0.24 * bb_120.Delta(i))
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

   if(touch34BB)
      return false;

   if(!isWorkTimeNow)
      return false;
   
   if(Bar(1).Open() - Bar(1).Close() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;

   if(Bar(1).Close() > bb_120.Upper(1) - _paramExpert.GetSetParam().BorderLowFromLevel_BB * bb_120.Delta(1))
      return false;

   if(Bar(1).Close() > bb_120.Upper(1) - _paramExpert.GetSetParam().BorderHighFromLevel_BB * bb_120.Delta(1))
   {
      if(((_F_ML._mode != _PRINT) && aqua.Length() <= 15) || (((_F_ML._mode == _PRINT) || (_F_All._mode == _PRINT)) && (aqua.Length() == InpNumberBarPrint)))
         return true;
   }


   return false;
}


bool CSignalBB::CheckModelsTreshold(string direct, double treshold, double percentModels)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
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

//   double value = 0;
//   int numberModels = 0;
//   int numberModelsBiggerTreshold = 0;
//   if(aquaLength <= _arrayGBM.Total())
//   {
//      if((CArrayObj*)_arrayGBM.At(aquaLength - 1) != NULL)
//      {
//         for(int i = 0; i < ((CArrayObj*)_arrayGBM.At(aquaLength - 1)).Total(); i++)
//         {
//            value = ((CModel*)((CArrayObj*)_arrayGBM.At(aquaLength - 1)).At(i)).Predict(_F_ML);
//         }
//         if(value > treshold)
//         {
//            numberModelsBiggerTreshold++;
//         }
//         numberModels += ((CArrayObj*)_arrayGBM.At(aquaLength - 1)).Total();
//      }
//   }
//
//   if(aquaLength <= _arrayRF.Total())
//   {
//      if((CArrayObj*)_arrayRF.At(aquaLength - 1) != NULL)
//      {
//         for(int i = 0; i < ((CArrayObj*)_arrayRF.At(aquaLength - 1)).Total(); i++)
//         {
//            value = ((CModel*)((CArrayObj*)_arrayRF.At(aquaLength - 1)).At(i)).Predict(_F_ML);
//         }
//         if(value > treshold)
//         {
//            numberModelsBiggerTreshold++;
//         }
//         numberModels += ((CArrayObj*)_arrayRF.At(aquaLength - 1)).Total();
//      }
//   }
//
//   if(aquaLength <= _arrayXGB.Total())
//   {
//      if((CArrayObj*)_arrayXGB.At(aquaLength - 1) != NULL)
//      {
//         for(int i = 0; i < ((CArrayObj*)_arrayXGB.At(aquaLength - 1)).Total(); i++)
//         {
//            value = ((CModel*)((CArrayObj*)_arrayXGB.At(aquaLength - 1)).At(i)).Predict(_F_ML);
//         }
//         if(value > treshold)
//         {
//            numberModelsBiggerTreshold++;
//         }
//         numberModels += ((CArrayObj*)_arrayXGB.At(aquaLength - 1)).Total();
//      }
//   }
//
//
//   bool result = false;
//   if(numberModels > 0)
//   {
//      if((numberModelsBiggerTreshold / numberModels * 100) >= percentModels)
//      {
//         result = true;
//      }
//   }
//
//   return result;
   return false;
}


bool CSignalBB::CheckModels(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
      _F_All.SetValueFilterForLong();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
      CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
      _F_All.SetValueFilterForShort();
   }
   else
   {
      return false;
   }

   if(aquaLength < 1)
      return false;

   pred_tar outPredTar[];
   _arrayXGB.PredictNorm(aquaLength, _F_All, outPredTar);

   return false;
}

double CSignalBB::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalBB::Check(string direct)
{
   int aquaLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
      CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);
      aquaLength = aqua.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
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


CArea* CSignalBB::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBull *arrayAqua = wave.GetArrayAqua();
   CAquaBull* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}


CArea* CSignalBB::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CArrayAquaBear *arrayAqua = wave.GetArrayAqua();
   CAquaBear* aqua = arrayAqua.At(arrayAqua.Total() - 1);

   if(aqua == NULL || !aqua.Into())
      return NULL;

   return aqua;
}

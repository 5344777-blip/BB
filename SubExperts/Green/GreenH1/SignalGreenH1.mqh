#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertGreenH1.mqh"
#include "Filters\GreenH1BaseFiltersAll.mqh"
#include "Filters\GreenH1BaseFiltersML.mqh"
#include "Filters\GreenH1BaseFiltersSuper.mqh"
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

class CSignalGreenH1 : public CSignal
{
   public: CSignalGreenH1(CConfig* paramExpert);
   public: ~CSignalGreenH1(){};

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


void CSignalGreenH1::CreatNewFields()
{
   _F_All = new CBreakBaseFiltersAll();
   _F_ML = new CBreakBaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CBreakGBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CBreakUSDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CBreakEURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CBreakEURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CBreakBTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CBreakAUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CBreakETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CBreakEURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CBreakDAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CBreakGOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CBreakNIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CBreakNQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CBreakNZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CBreakSILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CBreakSPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CBreakTESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CBreakUSDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CBreakWTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CBreakGBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


void CSignalGreenH1::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelGreenH1_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelGreenH1_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelGreenH1_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelGreenH1_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelGreenH1_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelGreenH1_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelGreenH1_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelGreenH1_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelGreenH1_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelGreenH1_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelGreenH1_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelGreenH1_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


CSignalGreenH1::CSignalGreenH1(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalGreenH1::MainEntryConditionsLong()
{  
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(!green.isStart || !green.isFinish)
      return false;

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   CMagentaBull* lastMagentaBull = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   else
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   if(continueGreen.Length() == 1)
   {
      CleanLongArrayResultsModel();
   }
   
   if(!isWorkTimeNow)
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Weekend && ((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 18) || datetimeNow.day_of_week == 6))
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Summer && (datetimeNow.mon >= 7 && datetimeNow.mon <= 8))
      return false;

   if(Bars(_Symbol,PERIOD_M15,green.dtPenetraition,green.dtStopGreenDay) <= _paramExpert.GetSetParam().MinGreenLength)
      return false;

   if(Bar(1).Close() - Bar(1).Open() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;

   if(bb_120.Upper(1) - Bar(1).Close() < PointATR(_paramExpert.GetSetParam().BorderFromBB_Green))
      return false;

   if(green.High() - Bar(1).Close() < PointATR(_paramExpert.GetSetParam().BorderFromGreen))
      return false;

   if(lastMagentaBull != NULL && lastMagentaBull.GetNumbersBeginningGreenDay() >= _paramExpert.GetSetParam().MagentaGreenDays)
      return false;

   if(wave.TotalGreenDays() >= _paramExpert.GetSetParam().TotalGreenDays)
      return false;

   if((iClose(_Symbol,PERIOD_M15,green.IndexHigh()) - Bar(1).Close()) / (iClose(_Symbol,PERIOD_M15,green.IndexHigh()) - bb_120.Upper(Bars(_Symbol,PERIOD_M15,green.dtPenetraition,TimeCurrent()))) 
   < _paramExpert.GetSetParam().Fibo)
      if(green.H1() > PointATR(1000))
         return false;

//// Signal

   if(continueGreen.Length() > 40)
      return false;

   if(wave.TotalGreenDays() <= 1 && green.H1() / green.H2() > _paramExpert.GetSetParam().greenH1H2_size1 && green.H1() > PointATR(_paramExpert.GetSetParam().greenH1_size1))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT)) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && continueGreen.Length() == InpNumberBarPrint))
         return true;
   }

   if(wave.TotalGreenDays() > 1 && green.H1() / green.H2() > _paramExpert.GetSetParam().greenH1H2_size2 && green.H1() > PointATR(_paramExpert.GetSetParam().greenH1_size2))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT)) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && continueGreen.Length() == InpNumberBarPrint))
         return true;
   }


   return false;
}


bool CSignalGreenH1:: MainEntryConditionsShort()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_480_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(!green.isStart || !green.isFinish)
      return false;

   if(continueGreen == NULL || !continueGreen.Into())
      return  false;

   MqlDateTime datetimeNow;
   TimeToStruct(TimeCurrent(),datetimeNow);

   CMagentaBear* lastMagentaBear = wave.GetArrayMagenta().At(wave.GetArrayMagenta().Total() - 1);

   bool isWorkTimeNow = false;

   if(datetimeNow.mon >= 11 || datetimeNow.mon <= 3)
      isWorkTimeNow = datetimeNow.hour <= 1 + _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= 1 + _paramExpert.GetSetParam().timeTradeStart;
   else
      isWorkTimeNow = datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinish && datetimeNow.hour >= _paramExpert.GetSetParam().timeTradeStart;

   if(datetimeNow.day_of_week == 5)
      isWorkTimeNow = isWorkTimeNow && (datetimeNow.hour <= _paramExpert.GetSetParam().timeTradeFinishFriday);

   if(continueGreen.Length() == 1)
   {
      CleanShortArrayResultsModel();
   }

   if(!isWorkTimeNow)
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Weekend && ((datetimeNow.day_of_week == 0 && datetimeNow.hour <= 18) || datetimeNow.day_of_week == 6))
      return false;

   if(ATR_P(1) < _paramExpert.GetSetParam().ATR_Summer && (datetimeNow.mon >= 7 && datetimeNow.mon <= 8))
      return false;

   if(Bars(_Symbol,PERIOD_M15,green.dtPenetraition,green.dtStopGreenDay) <= _paramExpert.GetSetParam().MinGreenLength)
      return false;

   if(Bar(1).Open() - Bar(1).Close() < PointATR(_paramExpert.GetSetParam().BarSize))
      return false;

   if(Bar(1).Close() - bb_120.Lower(1) < PointATR(_paramExpert.GetSetParam().BorderFromBB_Green))
      return false;

   if(Bar(1).Close() - green.Low() < PointATR(_paramExpert.GetSetParam().BorderFromGreen))
      return false;

   if(lastMagentaBear != NULL && lastMagentaBear.GetNumbersBeginningGreenDay() >= _paramExpert.GetSetParam().MagentaGreenDays)
      return false;

   if(wave.TotalGreenDays() >= _paramExpert.GetSetParam().TotalGreenDays)
      return false;

   if((Bar(1).Close() - iClose(_Symbol,PERIOD_M15,green.IndexLow())) / (bb_120.Lower(Bars(_Symbol,PERIOD_M15,green.dtPenetraition,TimeCurrent())) - iClose(_Symbol,PERIOD_M15,green.IndexLow())) < _paramExpert.GetSetParam().Fibo)
      if(green.H1() > PointATR(1000))
         return false;

   if(continueGreen.Length() > 40)
      return false;

   if(wave.TotalGreenDays() <= 1 && green.H1() / green.H2() > _paramExpert.GetSetParam().greenH1H2_size1 && green.H1() > PointATR(_paramExpert.GetSetParam().greenH1_size1))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT)) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && continueGreen.Length() == InpNumberBarPrint))
         return true;
   }

   if(wave.TotalGreenDays() > 1 && green.H1() / green.H2() > _paramExpert.GetSetParam().greenH1H2_size2 && green.H1() > PointATR(_paramExpert.GetSetParam().greenH1_size2))
   {
      if(((_F_ML._mode != _PRINT) && (_F_All._mode != _PRINT)) || (((_F_ML._mode == _PRINT)||(_F_All._mode == _PRINT)) && continueGreen.Length() == InpNumberBarPrint))
         return true;
   }


   return false;
}


bool CSignalGreenH1::CheckModels(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenLength < 1)
      return false;

   pred_tar outPredTar[];
   _arrayXGB.PredictNorm(continueGreenLength, _F_All, outPredTar);

   bool result = (outPredTar[0].CountModels == 0) ? false :((outPredTar[0].Predict / outPredTar[0].CountModels) > InpTreshold_az);

   return result;
}


double CSignalGreenH1::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM - 0.25) * (avAvSumGBM > 0 ? 1 : 0) / 0.5  + (avAvSumRF - 0.15) * (avAvSumRF > 0 ? 1 : 0) / 0.7 + (avAvSumXGB - 0.32) * (avAvSumXGB > 0 ? 1 : 0) / 0.36) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}


bool CSignalGreenH1::Check(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
      CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else
   {
      return false;
   }

   if (continueGreenLength < 1)
      return false;

   bool result = false;

   if(direct == "Long")
   {
      result = _F_Super.CArrFilter::CheckLong(continueGreenLength);
   }
   if(direct == "Short")
   {
      result = _F_Super.CArrFilter::CheckShort(continueGreenLength);
   }


   return result;
}


CArea* CSignalGreenH1::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBullH1;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}


CArea* CSignalGreenH1::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBearH1;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}

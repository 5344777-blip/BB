#include "..\..\..\ExpertBBPenetrationGBP.mq5"
#include "..\..\..\Signal\Signal.mqh"
#include "SubExpertGreen.mqh"
#include "Filters\GreenBaseFiltersAll.mqh"
#include "Filters\GreenBaseFiltersML.mqh"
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


class CSignalGreen : public CSignal
{
   public: CSignalGreen(CConfig* paramExpert);
   public: ~CSignalGreen(){};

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


void CSignalGreen::CreatModel()
{
   //if(InpSymbol == GBPUSD) {CreatModelGreen_GBPUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == AUDUSD) {CreatModelGreen_AUDUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == BTCUSD) {CreatModelGreen_BTCUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == ETHUSD) {CreatModelGreen_ETHUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURCHF) {CreatModelGreen_EURCHF(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURGBP) {CreatModelGreen_EURGBP(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == EURUSD) {CreatModelGreen_EURUSD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GBPJPY) {CreatModelGreen_GBPJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == TESLA) {CreatModelGreen_TESLAD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == DAX) {CreatModelGreen_DAX(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == GOLD) {CreatModelGreen_GOLD(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
   //if(InpSymbol == USDJPY) {CreatModelGreen_USDJPY(GetPointer(_arrayGBM),GetPointer(_arrayRF),GetPointer(_arrayXGB)); return;};
}


void CSignalGreen::CreatNewFields()
{
   _F_All = new CGreenBaseFiltersAll();
   _F_ML = new CGreenBaseFiltersML(GetPointer(_F_All));

   if(InpSymbol == GBPUSD)
   {
      _F_Super = new CGreenGBPUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDJPY)
   {
      _F_Super = new CGreenUSDJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURUSD)
   {
      _F_Super = new CGreenEURUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURGBP)
   {
      _F_Super = new CGreenEURGBP_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == BTCUSD)
   {
      _F_Super = new CGreenBTCUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == AUDUSD)
   {
      _F_Super = new CGreenAUDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == ETHUSD)
   {
      _F_Super = new CGreenETHUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == EURCHF)
   {
      _F_Super = new CGreenEURCHF_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == DAX)
   {
      _F_Super = new CGreenDAX_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GOLD)
   {
      _F_Super = new CGreenGOLD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NIKK225)
   {
      _F_Super = new CGreenNIKK225_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NQ100)
   {
      _F_Super = new CGreenNQ100_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == NZDUSD)
   {
      _F_Super = new CGreenNZDUSD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SILVER)
   {
      _F_Super = new CGreenSILVER_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == SPX500)
   {
      _F_Super = new CGreenSPX500_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == TESLA)
   {
      _F_Super = new CGreenTESLA_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == USDCAD)
   {
      _F_Super = new CGreenUSDCAD_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == WTI)
   {
      _F_Super = new CGreenWTI_FiltersSuper(GetPointer(_F_All));
      return;
   }

   if(InpSymbol == GBPJPY)
   {
      _F_Super = new CGreenGBPJPY_FiltersSuper(GetPointer(_F_All));
      return;
   }
}


CSignalGreen::CSignalGreen(CConfig* paramExpert) : CSignal(paramExpert)
{
   _paramExpert = paramExpert;

   CreatNewFields();
   CreatModel();
}


bool CSignalGreen::MainEntryConditionsLong()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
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

   if(continueGreen.Length() > 15)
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


bool CSignalGreen:: MainEntryConditionsShort()
{
   CCustomBB* bb_120 = ExtExpert.GetBB_120_M15();

   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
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

   if((Bar(1).Close() - iClose(_Symbol,PERIOD_M15,green.IndexLow())) / (bb_120.Lower(Bars(_Symbol,PERIOD_M15,green.dtPenetraition,TimeCurrent())) - iClose(_Symbol,PERIOD_M15,green.IndexLow())) 
   < _paramExpert.GetSetParam().Fibo)
      if(green.H1() > PointATR(1000))
         return false;

   if(continueGreen.Length() > 15)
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


bool CSignalGreen::CheckModels(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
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

double CSignalGreen::AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB)
{
   return ((avAvSumGBM) * (avAvSumGBM > 0 ? 1 : 0) + (avAvSumRF) * (avAvSumRF > 0 ? 1 : 0) + (avAvSumXGB) * (avAvSumXGB > 0 ? 1 : 0)) / ((avAvSumGBM > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + (avAvSumXGB > 0 ? 1 : 0) + DBL_EPSILON);
}

bool CSignalGreen::Check(string direct)
{
   int continueGreenLength = 0;
   if(direct == "Long")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
      CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);
      CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
      CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;
      continueGreenLength = continueGreen.Length();
   }
   else if(direct == "Short")
   {
      CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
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


CArea* CSignalGreen::GetAreaOpenDealLong()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBull;
   CRedBull *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBullAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}


CArea* CSignalGreen::GetAreaOpenDealShort()
{
   CArrayRed *arrayWave = ExtExpert.arrayWaveBear;
   CRedBear *wave = arrayWave.At(arrayWave.Total() - 1);

   CGreenDayBearAdvanced *green = wave.GetGreenDay(wave.TotalGreenDays() - 1);
   CArea *continueGreen = (green != NULL) ? green.GetContinue() : NULL;

   if(continueGreen == NULL || !continueGreen.Into())
      return NULL;

   return continueGreen;
}

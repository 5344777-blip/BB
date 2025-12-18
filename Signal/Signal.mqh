#include "..\SubExpert.mqh"
#include "..\Filter\OptObj_BaseFilterAll.mqh"
#include "..\Filter\OptObj_BaseFilterSuper.mqh"
#include "..\Filter\OptObj_BaseFilterML.mqh"

#include "..\Model\GBM.mqh"
#include "..\Model\RF.mqh"
#include "..\Model\XGB.mqh"
#include "..\Model\ArrayResultsModel.mqh"
#include "..\Model\ArrayModels.mqh"

#include "..\Core\Wave\AreaWave.mqh"


class CSignal
{
   public: CSignal(CConfig* paramExpert);
   public: ~CSignal();

   public: virtual int LongCondition();
   public: virtual int ShortCondition();

   protected: virtual bool MainEntryConditionsLong(){return false;};
   protected: virtual bool MainEntryConditionsShort(){return false;};

   protected: COptObj_BaseFilterAll* _F_All;
   protected: COptObj_BaseFilterSuper* _F_Super;
   protected: COptObj_BaseFilterML* _F_ML;

   protected: CArrayObj _arrayGBM;
   protected: CArrayModels _arrayRF;
   protected: CArrayModels _arrayXGB;

   protected: CArrayObj _metaRF;

   private: virtual void CreatNewFields() = 0;
   private: virtual void CreatModel() = 0;
   private: void DeleteFields();
   private: void RefreshFields();
   public: virtual bool CheckModels(string direct) = 0;
   public: virtual bool Check(string direct) = 0;

   protected: double PredictMeta(int indexBar);

   protected: CArrayResultsModel* _arrLongPredGBM;
   protected: CArrayResultsModel* _arrLongPredRF;
   protected: CArrayResultsModel* _arrLongPredXGB;

   protected: CArrayResultsModel* _arrShortPredGBM;
   protected: CArrayResultsModel* _arrShortPredRF;
   protected: CArrayResultsModel* _arrShortPredXGB;

   protected: void CleanLongArrayResultsModel();
   protected: void CleanShortArrayResultsModel();

   protected: CArrayDouble* _ValuesPredictAllModels;
   protected: void AddValuePredictAllModels(double value){_ValuesPredictAllModels.Add(value);};
   protected: bool CheckAllModelsTreshold(double valueTreshold, double percentModels);
   protected: double GetAverPredPrevBar(string direct, int aquaLength, int maxPeriodAverModelCurr, int requiredNumberBarsForAverCurr);
   protected: virtual double AverPredPrevBarFormula(double avAvSumGBM, double avAvSumRF, double avAvSumXGB) = 0;

   protected: CConfig _paramExpert;
   //protected: CAreaWave* _areaDeal;
   protected: virtual CArea* GetAreaOpenDealLong() = 0;
   protected: virtual CArea* GetAreaOpenDealShort() = 0;

   public: void AddFramesLong();
   public: void AddFramesShort();
   public: void AddColumnNamesFrames();

   protected: double _levelLong;
   protected: double _levelShort;
};


CSignal::CSignal(CConfig* paramExpert)
{
   _paramExpert = paramExpert;

   _arrShortPredGBM = new CArrayResultsModel();
   _arrShortPredRF = new CArrayResultsModel();
   _arrShortPredXGB = new CArrayResultsModel();

   _arrLongPredGBM = new CArrayResultsModel();
   _arrLongPredRF = new CArrayResultsModel();
   _arrLongPredXGB = new CArrayResultsModel();

   _levelLong = 0;
   _levelShort = 0;
}


CSignal::~CSignal()
{
   DeleteFields();

   delete _arrShortPredGBM;
   delete _arrShortPredRF;
   delete _arrShortPredXGB;
   delete _arrLongPredGBM;
   delete _arrLongPredRF;
   delete _arrLongPredXGB;
}


void CSignal::RefreshFields()
{
   DeleteFields();
   CreatNewFields();
   _ValuesPredictAllModels = new CArrayDouble();
}


void CSignal::DeleteFields()
{
   delete(_F_All);
   delete(_F_Super);
   delete(_F_ML);
   delete(_ValuesPredictAllModels);
}


bool CSignal::CheckAllModelsTreshold(double valueTreshold, double percentModels)
{
   bool result = false;
   double numberModels = _ValuesPredictAllModels.Total();
   double numberModelsBiggerTreshold = 0;
   if(numberModels > 0)
   {
      for(int i = 0; i < numberModels; i++)
      {
         if(_ValuesPredictAllModels.At(i) >= valueTreshold)
         {
            numberModelsBiggerTreshold++;
         }
      }
      if((numberModelsBiggerTreshold / numberModels * 100) >= percentModels)
      {
         result = true;
      }
   }

   return result;
}


void CSignal::CleanShortArrayResultsModel()
{
   delete _arrShortPredGBM;
   delete _arrShortPredRF;
   delete _arrShortPredXGB;

   _arrShortPredGBM = new CArrayResultsModel();
   _arrShortPredRF = new CArrayResultsModel();
   _arrShortPredXGB = new CArrayResultsModel();
}


void CSignal::CleanLongArrayResultsModel()
{
   delete _arrLongPredGBM;
   delete _arrLongPredRF;
   delete _arrLongPredXGB;

   _arrLongPredGBM = new CArrayResultsModel();
   _arrLongPredRF = new CArrayResultsModel();
   _arrLongPredXGB = new CArrayResultsModel();
}


int CSignal::LongCondition()
{
   RefreshFields();
   int signal = 0;

   if(GetAreaOpenDealLong() == NULL)
      return 0;

   if(MainEntryConditionsLong())
   {
      signal = 100;

      if(_F_Super._mode == _WORK)
      {
         bool FSuper = Check("Long");
         if(!FSuper)
         {
            signal = 0;
         }
      }

      if(_F_ML._mode == _MODEL)
      {
         _F_ML.CArrFilter:: CreateAndAdd();
         bool Fil = CheckModels("Long");
         if(!Fil)
         {
            signal = 0;
         }
      }
   }

   return signal;
}


int CSignal:: ShortCondition()
{
   RefreshFields();
   int signal = 0;

   if(GetAreaOpenDealShort() == NULL)
      return 0;

   if(MainEntryConditionsShort())
   {
      signal = 100;

      if(_F_Super._mode == _WORK)
      {
         bool FSuper = Check("Short");
         if(!FSuper)
         {
            signal = 0;
         }
      }

      if(_F_ML._mode == _MODEL)
      {
         _F_ML.CArrFilter:: CreateAndAdd();
         bool Fil = CheckModels("Short");
         if(!Fil)
         {
            signal = 0;
         }
      }
   }

   return signal;
}

double CSignal::PredictMeta(int indexBar)
{
//   double predicts[];
//   int countModel_RF = ((CArrayObj*)_arrayRF.At(indexBar)).Total();
//   int countModel_GBM = ((CArrayObj*)_arrayGBM.At(indexBar)).Total();
//   int countModel_XGB = ((CArrayObj*)_arrayXGB.At(indexBar)).Total();
//   int countModel = countModel_RF + countModel_GBM + countModel_XGB;
//   ArrayResize(predicts,countModel);
//
//   int j = 0;
//   for(int i = 0; i < countModel_RF; i++)
//   {
//      predicts[j] = ((CModel*)((CArrayObj*)_arrayRF.At(indexBar)).At(i)).Predict(_F_ML);
//      j++;
//   }
//
//   for(int i = 0; i < countModel_GBM; i++)
//   {
//      predicts[j] = ((CModel*)((CArrayObj*)_arrayGBM.At(indexBar)).At(i)).Predict(_F_ML);
//      j++;
//   }
//
//   for(int i = 0; i < countModel_XGB; i++)
//   {
//      predicts[j] = ((CModel*)((CArrayObj*)_arrayXGB.At(indexBar)).At(i)).Predict(_F_ML);
//      j++;
//   }
//
//   return ((CModel*)(_metaRF.At(indexBar))).Predict(predicts);
   return 0;
}


double CSignal::GetAverPredPrevBar(string direct, int aquaLength, int maxPeriodAverModelCurr, int requiredNumberBarsForAverCurr)
{
   double avAvSumGBM = 0;
   double avAvSumRF = 0;
   double avAvSumXGB = 0;
   double result = false;
   if(direct == "Long")
   {
      avAvSumGBM = _arrLongPredGBM.GetAverPred(aquaLength,maxPeriodAverModelCurr,requiredNumberBarsForAverCurr);
      avAvSumRF = _arrLongPredRF.GetAverPred(aquaLength,maxPeriodAverModelCurr,requiredNumberBarsForAverCurr);
      avAvSumXGB = _arrLongPredXGB.GetAverPred(aquaLength,maxPeriodAverModelCurr,requiredNumberBarsForAverCurr);
   }
   else if(direct == "Short")
   {
      avAvSumGBM = _arrShortPredGBM.GetAverPred(aquaLength,maxPeriodAverModelCurr,requiredNumberBarsForAverCurr);
      avAvSumRF = _arrShortPredRF.GetAverPred(aquaLength,maxPeriodAverModelCurr,requiredNumberBarsForAverCurr);
      avAvSumXGB = _arrShortPredXGB.GetAverPred(aquaLength,maxPeriodAverModelCurr,requiredNumberBarsForAverCurr);
   }
   else
   {
      return false;
   }

   result = AverPredPrevBarFormula(avAvSumGBM,avAvSumRF,avAvSumXGB);
   return result;
}


void CSignal::AddFramesLong()
{

   if(_F_All._mode == _PRINT)
   {
      RefreshFields();
      _F_All.CArrFilter:: CreateAndAdd();
      _F_All.SetValueFilterForLong();
   
      string str = IntegerToString(InpNumberBarPrint) + " " + DoubleToString(InpTarget) + " " +
                   TimeToString(iTime(_Symbol,PERIOD_CURRENT,0),TIME_DATE|TIME_SECONDS) + " "+
                   TimeToString(GetAreaOpenDealLong().Start(),TIME_DATE|TIME_SECONDS) + " "+
                   DoubleToString(ATR(1)) + " "+ DoubleToString(_levelLong) + " " + DoubleToString(iClose(_Symbol,PERIOD_CURRENT,1)) + " " +
                   DoubleToString(SymbolInfoDouble(_Symbol,SYMBOL_TRADE_CONTRACT_SIZE));

      str += _F_All.GetStringValueFilters();
   
      char stat_fil[];
      StringToCharArray(str,stat_fil);
   
      if(!FrameAdd("Filters",1,0,stat_fil))
         Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));

      return;
   }

   if(_F_ML._mode == _PRINT)
   {
      RefreshFields();
      _F_ML.CArrFilter:: CreateAndAdd();
      _F_ML.SetValueFilterForLong();
   
      string str = IntegerToString(InpNumberBarPrint) + " " + DoubleToString(InpTarget) + " " +
                   TimeToString(iTime(_Symbol,PERIOD_CURRENT,0),TIME_DATE|TIME_SECONDS) + " "+
                   TimeToString(GetAreaOpenDealLong().Start(),TIME_DATE|TIME_SECONDS) + " "+
                   DoubleToString(ATR(1)) + " " + DoubleToString(_levelLong) + " " + DoubleToString(iClose(_Symbol,PERIOD_CURRENT,1)) + " " +
                   DoubleToString(SymbolInfoDouble(_Symbol,SYMBOL_TRADE_CONTRACT_SIZE));

      str += _F_ML.GetStringValueFilters();
   
      char stat_fil[];
      StringToCharArray(str,stat_fil);
   
      if(!FrameAdd("Filters",1,0,stat_fil))
         Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));

      return;
   }
}


void CSignal::AddFramesShort()
{
   if(_F_All._mode == _PRINT)
   {
      RefreshFields();
      _F_All.CArrFilter:: CreateAndAdd();
      _F_All.SetValueFilterForShort();
   
      string str = IntegerToString(InpNumberBarPrint) + " " + DoubleToString(InpTarget) + " " +
                   TimeToString(iTime(_Symbol,PERIOD_CURRENT,0),TIME_DATE|TIME_SECONDS) + " " +
                   TimeToString(GetAreaOpenDealShort().Start(),TIME_DATE|TIME_SECONDS) + " "+
                   DoubleToString(ATR(1)) + " "+ DoubleToString(_levelShort) + " " + DoubleToString(iClose(_Symbol,PERIOD_CURRENT,1)) + " " +
                   DoubleToString(SymbolInfoDouble(_Symbol,SYMBOL_TRADE_CONTRACT_SIZE));

      str += _F_All.GetStringValueFilters();
   
      char stat_fil[];
      StringToCharArray(str,stat_fil);
   
      if(!FrameAdd("Filters",1,0,stat_fil))
         Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));

      return;
   }

   if(_F_ML._mode == _PRINT)
   {
      RefreshFields();
      _F_ML.CArrFilter:: CreateAndAdd();
      _F_ML.SetValueFilterForShort();
   
      string str = IntegerToString(InpNumberBarPrint) + " " + DoubleToString(InpTarget) + " " +
                   TimeToString(iTime(_Symbol,PERIOD_CURRENT,0),TIME_DATE|TIME_SECONDS) + " " +
                   TimeToString(GetAreaOpenDealShort().Start(),TIME_DATE|TIME_SECONDS) + " "+
                   DoubleToString(ATR(1)) + " " + DoubleToString(_levelShort) + " " + DoubleToString(iClose(_Symbol,PERIOD_CURRENT,1)) + " " +
                   DoubleToString(SymbolInfoDouble(_Symbol,SYMBOL_TRADE_CONTRACT_SIZE));

      str += _F_ML.GetStringValueFilters();
   
      char stat_fil[];
      StringToCharArray(str,stat_fil);
   
      if(!FrameAdd("Filters",1,0,stat_fil))
         Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));

      return;
   }
}


void CSignal::AddColumnNamesFrames()
{
   if(_F_All._mode == _PRINT)
   {
      RefreshFields();
      _F_All.CArrFilter::CreateAndAdd();
      _F_All.SetValueFilterForLong();
      string str = "InpNumberBar" + " " + "InpTarget" + " " + "Date" + " " + "Time" + " " +  "DateWave" + " " + "TimeWave" + " " + "ATR" + " " + "Level" + " " + "Close" + " " + "SymbolConractSize";
   
      for(int i = 0; i < _F_All.TotalFilter(); i++)
      {
         str += " I" + IntegerToString(i);
      }
   
      char stat_fil[];
      StringToCharArray(str,stat_fil);
   
      if(!FrameAdd("Filters" + "_ColumnNames",1,0,stat_fil))
         Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));

      return;
   }

   if(_F_ML._mode == _PRINT)
   {
      RefreshFields();
      _F_ML.CArrFilter::CreateAndAdd();
      _F_ML.SetValueFilterForLong();
      string str = "InpNumberBar" + " " + "InpTarget" + " " + "Date" + " " + "Time" + " " +  "DateWave" + " " + "TimeWave" + " " + "ATR" + " " + "Level" + " " + "Close" + " " + "SymbolConractSize";
   
      for(int i = 0; i < _F_ML.TotalFilter(); i++)
      {
         str += " I" + IntegerToString(i);
      }
   
      char stat_fil[];
      StringToCharArray(str,stat_fil);
   
      if(!FrameAdd("Filters" + "_ColumnNames",1,0,stat_fil))
         Print(__FUNCTION__,"(): Error: "+IntegerToString(GetLastError()));

      return;
   }
}

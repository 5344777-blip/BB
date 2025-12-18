#include <Expert\ExpertTrailing.mqh>
#include "..\SubExpert.mqh"
//#include "..\Filter\OptObj_TP0.mqh"
//#include "..\Filter\OptObj_SL0.mqh"
//#include "..\Filter\OptObj_BaseSL1.mqh"
//#include "..\Filter\OptObj_BaseTP1.mqh"
#include "..\Model\ArrayResultsModel.mqh"


class CParentTrailingBB /*: public CExpertTrailing*/
{
   public: CParentTrailingBB();
   public: ~CParentTrailingBB();

   public: bool CheckTrailingStopLong(CPositionInfo* position,double& sl,double& tp);
   public: bool CheckTrailingStopShort(CPositionInfo* position,double& sl,double& tp);

   public: virtual bool CheckTrailingStopLongTp(CPositionInfo* position,double& tp) = 0;
   public: virtual bool CheckTrailingStopLongSl(CPositionInfo* position,double& sl) = 0;
   public: virtual bool CheckTrailingStopShortTp(CPositionInfo* position,double& tp) = 0;
   public: virtual bool CheckTrailingStopShortSl(CPositionInfo* position,double& sl) = 0;

   private: virtual void CreatNewFields() = 0;
   private: void DeleteFields();
   private: void RefreshFields();

   protected: COptObj_BaseFilter* _TP1;

   protected: CArrayObj _arrayGBM;
   protected: CArrayObj _arrayRF;
   protected: CArrayObj _arrayXGB;
   public: virtual double CheckModels(string direct) = 0;

   protected: CArrayResultsModel* _arrLongPredGBM;
   protected: CArrayResultsModel* _arrLongPredRF;
   protected: CArrayResultsModel* _arrLongPredXGB;

   protected: CArrayResultsModel* _arrShortPredGBM;
   protected: CArrayResultsModel* _arrShortPredRF;
   protected: CArrayResultsModel* _arrShortPredXGB;

   protected: void CleanLongArrayResultsModel();
   protected: void CleanShortArrayResultsModel();

   protected: double _optTP;
   protected: int _optSL;
   protected: int _optBorder;

   protected: CConfig _paramExpert;

   public: void AddFrames(){};
};


CParentTrailingBB::CParentTrailingBB()
{
   _arrLongPredGBM = new CArrayResultsModel();
   _arrLongPredRF = new CArrayResultsModel();
   _arrLongPredXGB = new CArrayResultsModel();

   _arrShortPredGBM = new CArrayResultsModel();
   _arrShortPredRF = new CArrayResultsModel();
   _arrShortPredXGB = new CArrayResultsModel();
}


CParentTrailingBB::~CParentTrailingBB()
{
   delete _TP1;
   delete _arrLongPredGBM;
   delete _arrLongPredRF;
   delete _arrLongPredXGB;
   delete _arrShortPredGBM;
   delete _arrShortPredRF;
   delete _arrShortPredXGB;
}


void CParentTrailingBB::RefreshFields()
{
   DeleteFields();
   CreatNewFields();
}


void CParentTrailingBB::DeleteFields()
{
   delete(_TP1);
}


void CParentTrailingBB::CleanShortArrayResultsModel()
{
   delete _arrShortPredGBM;
   delete _arrShortPredRF;
   delete _arrShortPredXGB;

   _arrShortPredGBM = new CArrayResultsModel();
   _arrShortPredRF = new CArrayResultsModel();
   _arrShortPredXGB = new CArrayResultsModel();
}


void CParentTrailingBB::CleanLongArrayResultsModel()
{
   delete _arrLongPredGBM;
   delete _arrLongPredRF;
   delete _arrLongPredXGB;

   _arrLongPredGBM = new CArrayResultsModel();
   _arrLongPredRF = new CArrayResultsModel();
   _arrLongPredXGB = new CArrayResultsModel();
}


bool CParentTrailingBB::CheckTrailingStopLong(CPositionInfo *position,double &sl,double &tp)
{
   tp = position.TakeProfit();
   sl = position.StopLoss();
   RefreshFields();
   bool resultTp = CheckTrailingStopLongTp(position,tp);

   RefreshFields();
   bool resultSl = CheckTrailingStopLongSl(position,sl);


   return resultTp || resultSl;
}


bool CParentTrailingBB::CheckTrailingStopShort(CPositionInfo *position,double &sl,double &tp)
{
   tp = position.TakeProfit();
   sl = position.StopLoss();
   RefreshFields();
   bool resultTp = CheckTrailingStopShortTp(position,tp);

   RefreshFields();
   bool resultSl = CheckTrailingStopShortSl(position,sl);


   return resultTp || resultSl;
}


bool CParentTrailingBB::CheckTrailingStopLongTp(CPositionInfo* position, double& tp)
{
   //double tpF0 = _TP0.GetTP0Long(position);
   //if (tpF0 != 0)
   //   tp = (tpF0 > position.PriceCurrent()) ? MathMin(tpF0, tp) : tp;

   //double tpF1 = _TP1.GetTPLong(position);
   //if (tpF1 != 0)
   //   tp = (tpF1 > position.PriceCurrent()) ? MathMin(tpF1, tp) : tp;

   //double tpF2 = _TP2.GetTPLong(position);
   //if (tpF2 != 0)
   //   tp = (tpF2 > position.PriceCurrent()) ? MathMin(tpF2, tp) : tp;

   int indexPosition = iBarShift(_Symbol,PERIOD_CURRENT,position.Time());

   if(_TP1._mode == _MODEL)
   {
      double tpModel = CheckModels("Long");
      if (tpModel > DBL_EPSILON)
      {
         tp = ExtExpert.GetBB_120_M15().Lower(indexPosition) + PointATR((int)tpModel);
      }
   }

   return true;
}


bool CParentTrailingBB::CheckTrailingStopShortTp(CPositionInfo* position, double& tp)
{
   //double tpF0 = _TP0.GetTP0Short(position);
   //if(tpF0 != 0)
   //   tp = (tpF0 < position.PriceCurrent()) ? MathMax(tpF0, tp) : tp;

   //double tpF1 = _TP1.GetTPShort(position);
   //if (tpF1 != 0)
   //   tp = (tpF1 < position.PriceCurrent()) ? MathMax(tpF1, tp) : tp;

   //double tpF2 = _TP2.GetTPShort(position);
   //if (tpF2 != 0)
   //   tp = (tpF2 < position.PriceCurrent()) ? MathMax(tpF2, tp) : tp;

   int indexPosition = iBarShift(_Symbol,PERIOD_CURRENT,position.Time());

   if(_TP1._mode == _MODEL)
   {
      double tpModel = CheckModels("Short");
      if (tpModel > DBL_EPSILON)
      {
         tp = ExtExpert.GetBB_120_M15().Upper(indexPosition) - PointATR((int)tpModel);
      }
   }

   return true;
}


bool CParentTrailingBB::CheckTrailingStopLongSl(CPositionInfo* position, double& sl)
{
   sl = position.StopLoss();
   //int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   //double price = position.PriceCurrent();
   //CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();

//   double slF0 = _SL0.GetSL0Long(position);
//   if(slF0 != 0)
//      sl = (slF0 < position.PriceCurrent()) ? MathMax(slF0, sl) : sl;
//
//   double slF1 = _SL1.GetSLLong(position);
//   if (slF1 != 0)
//      sl = (slF1 < position.PriceCurrent()) ? MathMax(slF1, sl) : sl;

   return true;
}


bool CParentTrailingBB::CheckTrailingStopShortSl(CPositionInfo* position, double& sl)
{
   sl = position.StopLoss();
   //int indexPosition = iBarShift(_Symbol,PERIOD_M5,position.Time());
   //CCustomBB* bb_120 = ExtExpert.GetBB_120_M5();
   //double price = position.PriceCurrent();

//   double slF0 = _SL0.GetSL0Short(position);
//   if (slF0 != 0)
//      sl = (slF0 > position.PriceCurrent()) ? MathMin(slF0, sl) : sl;
//
//   double slF1 = _SL1.GetSLShort(position);
//   if (slF1 != 0)
//      sl = (slF1 > position.PriceCurrent()) ? MathMin(slF1, sl) : sl;

   return true;
}

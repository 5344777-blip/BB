#include <Arrays\List.mqh>
#include <Arrays\ArrayDouble.mqh>
#include "Tree.mqh"
#include "..\Filter\OptObj_BaseFilter.mqh"

class CModel : public CList
{
   public: virtual double Predict(double &var[]) = 0;
   public: virtual double PredictRegr(double &var[]) = 0;

   protected: double _arrayNumberVar[];
   protected: double _arrayMeanVar[];
   protected: double _arrayMedianVar[];
   protected: double _arrayValueVar[];

   protected: double _tresholdStart;
   protected: double _tresholdFinish;

   protected: double _arrayNumbersBar[]; //номера баров на которых модель работает
   public: bool IsInputBar(int numberBar)
   {
      for(int i = 0; i < ArraySize(_arrayNumbersBar); i++)
         if(_arrayNumbersBar[i] == numberBar)
            return true;
      return false;
   }
   protected: int _valueTarget; //значение таргета
   public: int Target() {return _valueTarget;};

   public: double PredictNorm(COptObj_BaseFilter* filter)
   {
   double x = Predict(filter);
   double x2 = (1 / (1 + exp(-(_tresholdStart + _tresholdFinish * (Predict(filter))))));
      return(1 / (1 + exp(-(_tresholdStart + _tresholdFinish * (Predict(filter))))));
   };

   public: double Predict(COptObj_BaseFilter* filter)
   {
      WriteValueVar(filter);
      return Predict(_arrayValueVar);
   };

   public: double PredictRegr(COptObj_BaseFilter* filter)
   {
      WriteValueVar(filter);
      return PredictRegr(_arrayValueVar);
   };

   public: void WriteValueVar(COptObj_BaseFilter* filter)
   {
      ArrayResize(_arrayValueVar,ArraySize(_arrayNumberVar));
      filter.GetInd(_arrayNumberVar,_arrayValueVar);
   };
};

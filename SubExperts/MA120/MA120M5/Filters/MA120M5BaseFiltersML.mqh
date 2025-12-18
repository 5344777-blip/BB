#include "..\..\..\..\Filter\OptObj_BaseFilterML.mqh"


class CMA120M5BaseFiltersML:public COptObj_BaseFilterML
{
   public: CMA120M5BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CMA120M5BaseFiltersML::CMA120M5BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CMA120M5BaseFiltersML::AddNumberML()
{

};
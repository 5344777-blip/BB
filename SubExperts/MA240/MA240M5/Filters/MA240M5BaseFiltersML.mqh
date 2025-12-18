#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CMA240M5BaseFiltersML:public COptObj_BaseFilterML
{
   public: CMA240M5BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
};


CMA240M5BaseFiltersML::CMA240M5BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CMA240M5BaseFiltersML::AddNumberML()
{

};
#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CMA240BaseFiltersML:public COptObj_BaseFilterML
{
   public: CMA240BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
};


CMA240BaseFiltersML::CMA240BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CMA240BaseFiltersML::AddNumberML()
{

};
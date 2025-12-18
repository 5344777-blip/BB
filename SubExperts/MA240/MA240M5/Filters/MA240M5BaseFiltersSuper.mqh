#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CMA240M5BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CMA240M5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
};


CMA240M5BaseFiltersSuper::CMA240M5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CMA240M5BaseFiltersSuper::AddNumberSuper()
{

};

#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CMA240BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CMA240BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
};


CMA240BaseFiltersSuper::CMA240BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CMA240BaseFiltersSuper::AddNumberSuper()
{

};

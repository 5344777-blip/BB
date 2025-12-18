#include "..\..\..\..\Filter\OptObj_BaseFilterSuper.mqh"


class CMA120BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CMA120BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CMA120BaseFiltersSuper::CMA120BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CMA120BaseFiltersSuper::AddNumberSuper()
{

};

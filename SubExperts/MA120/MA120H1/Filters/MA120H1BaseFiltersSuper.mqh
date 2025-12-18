#include "..\..\..\..\Filter\OptObj_BaseFilterSuper.mqh"


class CMA120H1BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CMA120H1BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CMA120H1BaseFiltersSuper::CMA120H1BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CMA120H1BaseFiltersSuper::AddNumberSuper()
{
   int arr[] = {1};
   _numberSuper.AddArray(arr);
};

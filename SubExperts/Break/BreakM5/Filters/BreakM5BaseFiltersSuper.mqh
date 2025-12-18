#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBreakM5BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CBreakM5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBreakM5BaseFiltersSuper::CBreakM5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CBreakM5BaseFiltersSuper::AddNumberSuper()
{
   int arr[] = {1,2,3,4};
   _numberSuper.AddArray(arr);
};

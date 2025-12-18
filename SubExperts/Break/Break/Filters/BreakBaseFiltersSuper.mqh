#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBreakBaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CBreakBaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBreakBaseFiltersSuper::CBreakBaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CBreakBaseFiltersSuper::AddNumberSuper()
{
   int arr[] = {};
   _numberSuper.AddArray(arr);
};

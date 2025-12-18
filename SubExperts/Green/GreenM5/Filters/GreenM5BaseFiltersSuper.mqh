#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CGreenM5BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CGreenM5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CGreenM5BaseFiltersSuper::CGreenM5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CGreenM5BaseFiltersSuper::AddNumberSuper()
{
   int arr[] = {1,2,3,4};
   _numberSuper.AddArray(arr);
};

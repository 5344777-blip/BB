#include "..\..\..\..\Filter\OptObj_BaseFilterSuper.mqh"


class CBBM5BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CBBM5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBBM5BaseFiltersSuper::CBBM5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CBBM5BaseFiltersSuper::AddNumberSuper()
{
   int arr[] = {1,2,3,4};
   _numberSuper.AddArray(arr);
};

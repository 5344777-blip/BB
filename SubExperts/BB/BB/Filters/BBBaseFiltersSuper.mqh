#include "..\..\..\..\Filter\OptObj_BaseFilterSuper.mqh"


class CBBBaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CBBBaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBBBaseFiltersSuper::CBBBaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CBBBaseFiltersSuper::AddNumberSuper()
{
   int arr[] = {1,2,3,4};
   _numberSuper.AddArray(arr);
};

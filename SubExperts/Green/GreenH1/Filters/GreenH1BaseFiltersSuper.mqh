#include "..\..\..\..\Filter\OptObj_BaseFilterSuper.mqh"


class CGreenH1BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CGreenH1BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CGreenH1BaseFiltersSuper::CGreenH1BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CGreenH1BaseFiltersSuper::AddNumberSuper()
{
   int arr[] = {1};
   _numberSuper.AddArray(arr);
};

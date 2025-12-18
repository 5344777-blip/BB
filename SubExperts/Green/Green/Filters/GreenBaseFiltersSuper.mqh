#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CGreenBaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CGreenBaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CGreenBaseFiltersSuper::CGreenBaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CGreenBaseFiltersSuper::AddNumberSuper()
{

};

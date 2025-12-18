#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBackSpecialBaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CBackSpecialBaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBackSpecialBaseFiltersSuper::CBackSpecialBaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CBackSpecialBaseFiltersSuper::AddNumberSuper()
{

};

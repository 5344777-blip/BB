#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBackSpecialM5BaseFiltersSuper:public COptObj_BaseFilterSuper
{
   public: CBackSpecialM5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberSuper();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBackSpecialM5BaseFiltersSuper::CBackSpecialM5BaseFiltersSuper(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterSuper(ptrFilterAll)
{
};


void CBackSpecialM5BaseFiltersSuper::AddNumberSuper()
{

};

#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBackSpecialM5BaseFiltersML:public COptObj_BaseFilterML
{
   public: CBackSpecialM5BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBackSpecialM5BaseFiltersML::CBackSpecialM5BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CBackSpecialM5BaseFiltersML::AddNumberML()
{

};
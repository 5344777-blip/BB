#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBackSpecialBaseFiltersML:public COptObj_BaseFilterML
{
   public: CBackSpecialBaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBackSpecialBaseFiltersML::CBackSpecialBaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CBackSpecialBaseFiltersML::AddNumberML()
{

};
#include "..\..\..\..\Filter\OptObj_BaseFilterML.mqh"


class CBBBaseFiltersML:public COptObj_BaseFilterML
{
   public: CBBBaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBBBaseFiltersML::CBBBaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CBBBaseFiltersML::AddNumberML()
{
   int arr[] = {};
   _numberML.AddArray(arr);
};

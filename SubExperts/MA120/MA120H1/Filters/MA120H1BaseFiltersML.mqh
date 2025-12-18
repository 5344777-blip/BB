#include "..\..\..\..\Filter\OptObj_BaseFilterML.mqh"


class CMA120H1BaseFiltersML:public COptObj_BaseFilterML
{
   public: CMA120H1BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CMA120H1BaseFiltersML::CMA120H1BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CMA120H1BaseFiltersML::AddNumberML()
{
   int arr[] = {50};
   
   _numberML.AddArray(arr);
};
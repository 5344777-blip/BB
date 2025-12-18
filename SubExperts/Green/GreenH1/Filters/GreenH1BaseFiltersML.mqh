#include "..\..\..\..\Filter\OptObj_BaseFilterML.mqh"


class CGreenH1BaseFiltersML:public COptObj_BaseFilterML
{
   public: CGreenH1BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CGreenH1BaseFiltersML::CGreenH1BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CGreenH1BaseFiltersML::AddNumberML()
{
   int arr[] = {50};
   
   _numberML.AddArray(arr);
};
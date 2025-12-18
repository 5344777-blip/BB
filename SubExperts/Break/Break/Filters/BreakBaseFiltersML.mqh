#include "..\..\..\..\Filter\OptObj_BaseFilter.mqh"


class CBreakBaseFiltersML:public COptObj_BaseFilterML
{
   public: CBreakBaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBreakBaseFiltersML::CBreakBaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CBreakBaseFiltersML::AddNumberML()
{
   int arr[] = {91,151,160,64,68,130,78,40,92,79,93,98,70,120,67,66,152,100,107,103,77,14,128,114,99
   ,106,71,102,39,115,38,69,65,15,112,50,23,33,74,129,34,109,80,26,53,20,30,110,108,111,150,75,10,76,
   118,104,63,127,81,72,41,116,31,22,57,94,54,24,117,113,105,25,29,86,131,126,88,119,21,48,89,1,97,32
   ,16,47,162,56,60,0,73,161,157,121,87,85,59,138,90,55,35,144,42,36,163,82,52,28,159,43,3,83,62,19,164,124};

   _numberML.AddArray(arr);
};
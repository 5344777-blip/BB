#include "..\..\..\..\Filter\OptObj_BaseFilterML.mqh"


class CBBH1BaseFiltersML:public COptObj_BaseFilterML
{
   public: CBBH1BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll);
   protected:  void AddNumberML();
   protected: void CreateAndAdd_P2(){};
   public: void virtual CreateAndAdd_P1(CPositionInfo* position){};
   public: void virtual CreateAndAdd_P2(CPositionInfo* position){};
};


CBBH1BaseFiltersML::CBBH1BaseFiltersML(COptObj_BaseFilterAll* ptrFilterAll):COptObj_BaseFilterML(ptrFilterAll)
{
};


void CBBH1BaseFiltersML::AddNumberML()
{
   int arr[] = {50,10,91,151,107,152,160,67,68,77,92,98,93,114,34,64,70,130,78,99,108,128,
   66,40,79,118,165,71,100,106,102,8,129,23,39,110,104,103,120,112,76,109,41,30,115,38,15,
   116,113,131,89,105,20,119,46,24,26,69,80,33,57,127,53,144,117,94,126,74,65,75,86,111,9,63,
   31,81,54,150,72,22,29,121,25,166,87,56,83,88,158,36,35,21,32,55,85,14,84,73,161,59,162,60,
   13,133,138,136,90,145,28,1,123,159,52,18,58,42,12,97,157,134,3,82,154,164,0,153,137,143,155,44,19,62,95};
   
   _numberML.AddArray(arr);
};
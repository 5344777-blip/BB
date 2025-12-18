#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CPurpleBear_M15_480_LowVol: public CAreaWave
{
   public: CPurpleBear_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CPurpleBear_M15_480_LowVol();
   public: ~CPurpleBear_M15_480_LowVol();

   public: CPurpleBear_M15_480_LowVol(const CAreaWave &wave);
   public: CPurpleBear_M15_480_LowVol(const CPurpleBear_M15_480_LowVol &wave);

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
};


CPurpleBear_M15_480_LowVol::CPurpleBear_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
}


CPurpleBear_M15_480_LowVol::~CPurpleBear_M15_480_LowVol()
{
}


bool CPurpleBear_M15_480_LowVol::IsConditionStart(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) < ((CArrayPurpleBull*)_headArray).GetBB().Lower(1 + shift) - PointATR(10));
}


bool CPurpleBear_M15_480_LowVol::IsConditionFinish(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) > ((CArrayPurpleBull*)_headArray).GetBB().MA(1 + shift) - ((CArrayPurpleBear*)_headArray).GetBB().Delta(1 + shift) * 0.3 + PointATR(50));
}

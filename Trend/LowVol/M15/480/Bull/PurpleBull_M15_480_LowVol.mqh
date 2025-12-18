#include "..\..\..\..\..\Core\Wave\MA\MABull.mqh"


class CPurpleBull_M15_480_LowVol: public CAreaWave
{
   public: CPurpleBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray);
   public: CPurpleBull_M15_480_LowVol();
   public: ~CPurpleBull_M15_480_LowVol();

   public: CPurpleBull_M15_480_LowVol(const CAreaWave &wave);
   public: CPurpleBull_M15_480_LowVol(const CPurpleBull_M15_480_LowVol &wave);

   private: virtual bool IsConditionStart(int shift = 0);
   private: virtual bool IsConditionFinish(int shift = 0);
};


CPurpleBull_M15_480_LowVol::CPurpleBull_M15_480_LowVol(const GraphicsSettingsStruct &graphicsSettingsStruct,CArrayObj* headArray):
CAreaWave(graphicsSettingsStruct,headArray)
{
}


CPurpleBull_M15_480_LowVol::~CPurpleBull_M15_480_LowVol()
{
}


bool CPurpleBull_M15_480_LowVol::IsConditionStart(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) > ((CArrayPurpleBull*)_headArray).GetBB().Upper(1 + shift) + PointATR(10));
}


bool CPurpleBull_M15_480_LowVol::IsConditionFinish(int shift = 0)
{
   return (iClose(_Symbol,_timeFrame,1 + shift) < ((CArrayPurpleBull*)_headArray).GetBB().MA(1 + shift) + ((CArrayPurpleBull*)_headArray).GetBB().Delta(1 + shift) * 0.3 - PointATR(50));
}

#include "..\ArraySubWave.mqh"


class CArrayPurpleBear :public CArraySubWave
{
   public:  CArrayPurpleBear(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB);
   public:  ~CArrayPurpleBear(){};

   private: CCustomBB* _BB;
   public: CCustomBB* GetBB(){return _BB;};
};


CArrayPurpleBear::CArrayPurpleBear(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomBB* BB):
CArraySubWave(graphicsSettingsStruct)
{
   _timeFrame = BB.Period();
   _BB = BB;
}

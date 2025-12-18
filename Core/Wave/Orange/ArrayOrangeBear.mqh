#include "..\ArraySubWave.mqh"


class CArrayOrangeBear :public CArraySubWave
{
   public:  CArrayOrangeBear(const  GraphicsSettingsStruct & graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB);

   public: CCustomBB* _bigBB;
   public: CCustomBB* _m_BB;
   public: CCustomBB* GetBigBB(){return _bigBB;};
   public: CCustomBB* GetBB(){return _m_BB;};
   public:  ~CArrayOrangeBear(){};
};


CArrayOrangeBear::CArrayOrangeBear(const GraphicsSettingsStruct &graphicsSettingsStruct, CCustomBB* BB, CCustomBB* bigBB):
CArraySubWave(graphicsSettingsStruct)
{
   _timeFrame = BB.Period();
   _bigBB = bigBB;
   _m_BB = BB;
}

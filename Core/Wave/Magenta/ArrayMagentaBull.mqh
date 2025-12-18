#include <Arrays\ArrayObj.mqh>
#include "MagentaBull.mqh"


class CArrayMagentaBull : public CArraySubWave
{
   public: CArrayMagentaBull(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL);
   public: CMagentaBull* At(const int index)const {return CArrayObj::At(index);};
};


CArrayMagentaBull::CArrayMagentaBull(const GraphicsSettingsStruct &graphicsSettingsStruct,CRed* headRedWave = NULL):
CArraySubWave(graphicsSettingsStruct,headRedWave)
{
}

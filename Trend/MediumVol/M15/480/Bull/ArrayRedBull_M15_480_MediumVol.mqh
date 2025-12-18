#include <Arrays\ArrayObj.mqh>
#include "..\..\..\..\..\Core\Wave\Red\ArrayRed.mqh"
#include "RedBull_M15_480_MediumVol.mqh"


class CArrayRedBull_M15_480_MediumVol: public CArrayRedBull
{
   public: CArrayRedBull_M15_480_MediumVol(CArrayGreenDayBull *arrayGreenDayBull,CArrayGreenDayBear *arrayGreenDayBear,CCustomMA* ma,double distanse = 0.95);
   public: void Calculation(int shift = 0);
   protected: virtual CRedBull* NewWave(){return new CRedBull_M15_480_MediumVol(_arrayGreenDayBull,_arrayGreenDayBear,_MA,_isDraw,_widthDraw); };
};


CArrayRedBull_M15_480_MediumVol::CArrayRedBull_M15_480_MediumVol(CArrayGreenDayBull *arrayGreenDayBull,CArrayGreenDayBear *arrayGreenDayBear,CCustomMA* ma,double distanse = 0.95) :
CArrayRedBull(arrayGreenDayBull, arrayGreenDayBear, ma, distanse)
{
}


void CArrayRedBull_M15_480_MediumVol::Calculation(int shift = 0)
{
   CArrayRedBull::Calculation(shift);
   if(Total() > 0)
   {
      if(At(Total() - 1).IsStart() && !At(Total() - 1).IsFinish())
      {
         CRedBear *lastWaveBack = _arrayWave.At(_arrayWave.Total() - 1);

         if(lastWaveBack == NULL)
            return;

         CGreenDayBearAdvanced *lastGreenInWaveBack = lastWaveBack.GetGreenDay(lastWaveBack.TotalGreenDays() - 1);

         if(lastGreenInWaveBack != NULL)
         {
            if((At(Total() - 1).Length(shift) > 60 && lastGreenInWaveBack.H1() > PointATR(250)) || (At(Total() - 1).Length(shift) > 110))
            {
               IncNewZIndex();
               At(Total() - 1).SetNewZIndex(_newZIndex);
               _arrayWave.ResetNewZIndex();
            }
         }
      }
   }
}

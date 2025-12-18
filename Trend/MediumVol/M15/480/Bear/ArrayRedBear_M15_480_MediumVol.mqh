#include <Arrays\ArrayObj.mqh>
#include "..\..\..\..\..\Core\Wave\Red\ArrayRed.mqh"
#include "RedBear_M15_480_MediumVol.mqh"


class CArrayRedBear_M15_480_MediumVol: public CArrayRedBear
{
   public: CArrayRedBear_M15_480_MediumVol(CArrayGreenDayBear *arrayGreenDayBear,CArrayGreenDayBull *arrayGreenDayBull,CCustomMA* ma);
   public: void Calculation(int shift = 0);
   protected: virtual CRedBear* NewWave(){return new CRedBear_M15_480_MediumVol(_arrayGreenDayBear,_arrayGreenDayBull,_MA,_isDraw,_widthDraw); };
};


CArrayRedBear_M15_480_MediumVol::CArrayRedBear_M15_480_MediumVol(CArrayGreenDayBear *arrayGreenDayBear,CArrayGreenDayBull *arrayGreenDayBull,CCustomMA* ma) :
CArrayRedBear(arrayGreenDayBear, arrayGreenDayBull, ma)
{
}


void CArrayRedBear_M15_480_MediumVol::Calculation(int shift = 0)
{
   CArrayRedBear::Calculation(shift);
   if(Total() > 0)
   {
      if(At(Total() - 1).IsStart() && !At(Total() - 1).IsFinish())
      {
         CRedBull *lastWaveBack = _arrayWave.At(_arrayWave.Total() - 1);

         if(lastWaveBack == NULL)
            return;

         CGreenDayBullAdvanced *lastGreenInWaveBack = lastWaveBack.GetGreenDay(lastWaveBack.TotalGreenDays() - 1);
         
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

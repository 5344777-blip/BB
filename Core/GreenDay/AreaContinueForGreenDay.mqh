#include "../Area.mqh"
#include "GreenDay.mqh"

class CAreaContinueForGreenDay: public CArea
{
   public: virtual void Calculation(int shift = 0);
   public: CGreenDay* _headGreenDay;
};

void CAreaContinueForGreenDay::Calculation(int shift = 0)
{
}
